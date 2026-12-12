import styles from './AiOptionForm.module.css';
import buttonStyles from '../../components/buttons/ButtonTheme.module.css';
import { useEffect, useState } from 'react';
import sweetAlert from '../../components/SweetAlert';
import {fetchAiOptionRequirements} from '../../api/aiCustomApi';
const API_BASE_URL = process.env.REACT_APP_API_URL || 'http://localhost:3000';

const STEP_TO_CATEGORY = {
    1: 'base_type',
    2: 'material',
    3: 'variant',
    4: 'pendant',
    5: 'pattern',
    6: 'style',
    7: 'length',
};

function AiOptionForm({ initialData, onSubmit, onCancel }){
    const [requirements, setRequirements] = useState([]);
    const [isNewRequirement, setIsNewRequirement] = useState(false);
    const isEditMode = !!initialData?.component_id;
    const emptyForm = {
        name: '',
        step: 1,
        category: '',
        requirement: '',
        prompt_fragment: '',
        image_preview: '',
        image_file: null
    };
    const [formData, setFormData] = useState(emptyForm);
    const [previewUrl, setPreviewUrl] = useState('');

    useEffect(() => {
        if (initialData) {
            setFormData(prev => {
                const combined = { ...emptyForm, ...initialData };
                combined.category = STEP_TO_CATEGORY[combined.step] || '';
                return combined;
            });
        } else {
            setFormData({
                ...emptyForm,
                category: STEP_TO_CATEGORY[emptyForm.step] || ''
            });
        }
    }, [initialData]);

    useEffect(() => {
        const loadRequirements = async () => {
            try {
                const data = await fetchAiOptionRequirements();
                setRequirements(data);
            } catch (err) {
                console.error(err);
            }
        };

        loadRequirements();
    }, []);

    const handleChange = (e) => {
        const { name, value, type, files} = e.target;

        setFormData(prev => ({
            ...prev,
            [name]: type === 'file'
                ? files[0]
                : value
        }));
    };

    const getImagePreview = () => {
        if (formData.image_file) {
            return URL.createObjectURL(formData.image_file);
        }

        if (formData.image_preview) {
            return `http://localhost:3000${formData.image_preview}`;
        }

        return null;
    };

    useEffect(() => {
        let objectUrl = null;

        if (formData.image_file) {
            objectUrl = URL.createObjectURL(formData.image_file);
            setPreviewUrl(objectUrl);
        } else if (formData.image_preview) {
            setPreviewUrl(`${API_BASE_URL}${formData.image_preview}`);
        } else {
            setPreviewUrl('');
        }

        // Clean up the URL object when component unmounts or file changes
        return () => {
            if (objectUrl) {
                URL.revokeObjectURL(objectUrl);
            }
        };
    }, [formData.image_file, formData.image_preview]);

    const handleSave = () => {
        const missingFields = [];

        if (!formData.name.trim()) {
            missingFields.push('Label');
        }

        // Require an image if creating a new item, or if editing and no image exists
        if (!formData.image_file && !formData.image_preview) {
            missingFields.push('Image');
        }

        // If user clicked "Add New Requirement", ensure they actually typed one
        if (isNewRequirement && !formData.requirement.trim()) {
            missingFields.push('New Requirement');
        }

        if (!formData.prompt_fragment.trim()) {
            missingFields.push('Prompt Fragment');
        }

        if (missingFields.length > 0) {
            sweetAlert.warning({ // or sweetAlert.error / sweetAlert.fire depending on your wrapper
                title: 'Incomplete Form',
                text: `Please fill in: ${missingFields.join(', ')}`
            });
            return;
        }

        // Trim text inputs before submitting
        const cleanedData = {
            ...formData,
            name: formData.name.trim(),
            requirement: formData.requirement.trim(),
            prompt_fragment: formData.prompt_fragment.trim(),
        };

        onSubmit(cleanedData, initialData?.component_id, isEditMode);
    };

  
    return(
       <div className={styles.aiOptionDetails}>
            <div className={styles.aiOptionDetailsContentContainer}>
                <div className={styles.aiOptionCard}>
                    <div className={styles.formInput}>
                        <label><b>Label</b></label>
                        <input
                            type="text"
                            name="name"
                            value={formData.name}
                            onChange={handleChange}
                            placeholder='e.g. color,material'
                        />
                    </div>

                    <div className={styles.imageContainer}>
                        {getImagePreview() ? (
                            <img
                                // src={getImagePreview()}
                                src={previewUrl}
                                alt="AI Option Preview"
                            />
                        ) : (
                            <div className={styles.placeholder}>
                                <span>🖼️</span>
                                <p>No image uploaded</p>
                            </div>
                        )}

                        <div className={styles.fileUploadFormGroup}>
                            <label
                                htmlFor="image_file"
                                className={`${buttonStyles.button} ${buttonStyles.main}`}
                            >
                                {previewUrl ? 'Change Image' : 'Upload Image'}
                            </label>

                            <input
                                id="image_file"
                                type="file"
                                name="image_file"
                                accept="image/*"
                                onChange={handleChange}
                                hidden
                            />
                        </div>
                    </div>

                    <div className={styles.infoBox}>

                       <div className={styles.formInput}>
                            {/* <select
                                name="step"
                                value={formData.step}
                                onChange={handleChange}
                            >
                                {[1,2,3,4,5,6,7].map(step => (
                                    <option key={step} value={step}>
                                        Step {step}
                                    </option>
                                ))}
                            </select> */}
                            {/* <label>Step</label> */}
                           <div><b>Step: </b>{formData.step}</div>
                        </div>
                        <div className={styles.formInput}>
                            {/* <label>Category</label> */}
                            <div><b>Category: </b>{formData.category}</div>
                            {/* <input
                                type="text"
                                name="category"
                                value={formData.category}
                                readOnly
                                disabled
                            /> */}
                        </div>
                        <div className={styles.formInput}>
                            <label><b>Requirement</b></label>
                                {!isNewRequirement ? (
                                    <select
                                        name="requirement"
                                        value={formData.requirement}
                                        onChange={handleChange}
                                    >
                                        <option value="">-- Select Requirement --</option>

                                        {requirements.map((req, idx) => (
                                            <option key={idx} value={req}>
                                                {req}
                                            </option>
                                        ))}
                                    </select>
                                ) : (
                                     <div className={styles.formInput}>
                                        <input
                                            type="text"
                                            name="requirement"
                                            value={formData.requirement}
                                            onChange={handleChange}
                                            placeholder="Enter new requirement"
                                        />
                                    </div>
                                )}

                                <button
                                    type="button"
                                    className={`${buttonStyles.button} ${buttonStyles.main}`}
                                    onClick={() => {
                                        setIsNewRequirement(prev => {
                                            const next = !prev;
                                            if (next) {
                                                setFormData(prev => ({ ...prev, requirement: '' }));
                                            }
                                            return next;
                                        });
                                    }}
                                >
                                    {isNewRequirement ? 'Choose Existing' : 'Add New Requirement'}
                                </button>
                        </div>
                        <div className={styles.formInput}>
                            <label><b>Prompt Fragment</b></label>
                            <textarea
                                name="prompt_fragment"
                                value={formData.prompt_fragment}
                                onChange={handleChange}
                            />
                        </div>
                    </div>
                    <div className={styles.formBtns}>
                        <button className={`${buttonStyles.button} ${buttonStyles.cancel}`} 
                            onClick={async () => {
                                const result = await sweetAlert.confirm({
                                    title: 'Discard changes?',
                                    text: 'Your unsaved edits will be lost.',
                                    confirmText: 'Discard',
                                    cancelText: 'Keep Editing'
                                });

                                if (result.isConfirmed) {
                                    onCancel();
                                }
                            }} 
                        >
                            Discard
                        </button>
                        {/* <button className={`${buttonStyles.button} ${buttonStyles.green}`} onClick={() => onSubmit(formData, initialData?.component_id,isEditMode)}>Save</button> */}
                        <button className={`${buttonStyles.button} ${buttonStyles.green}`} onClick={handleSave}>Save</button>
                    </div>
                </div>
            </div>
        </div>
    )
}

export default AiOptionForm;