"
This trait is used by Famix models.
It provides an API for creating entities and adding them to the model.


"
Trait {
	#name : 'CmpTEntityCreator',
	#category : 'FamixMetamodelBulder-Generated-Model',
	#package : 'FamixMetamodelBulder-Generated',
	#tag : 'Model'
}

{ #category : 'meta' }
CmpTEntityCreator classSide >> annotation [

	<FMClass: #TEntityCreator super: #Object>
	<package: #'FamixMetamodelBulder-Generated'>
	<generated>
	^ self
]

{ #category : 'entity creation' }
CmpTEntityCreator >> newCompany [

	<generated>
	^ self add: CmpCompany new
]

{ #category : 'entity creation' }
CmpTEntityCreator >> newDepartment [

	<generated>
	^ self add: CmpDepartment new
]

{ #category : 'entity creation' }
CmpTEntityCreator >> newEmployee [

	<generated>
	^ self add: CmpEmployee new
]

{ #category : 'entity creation' }
CmpTEntityCreator >> newProject [

	<generated>
	^ self add: CmpProject new
]
