"
## Relations
======================

### Parents
| Relation | Origin | Opposite | Type | Comment |
|---|
| `department` | `CmpProject` | `projects` | `CmpDepartment` | |

### Other
| Relation | Origin | Opposite | Type | Comment |
|---|
| `employees` | `CmpProject` | `projects` | `CmpEmployee` | |


## Properties
======================

| Name | Type | Default value | Comment |
|---|
| `deadline` | `String` | nil | |
| `name` | `String` | nil | |

"
Class {
	#name : 'CmpProject',
	#superclass : 'CmpEntity',
	#instVars : [
		'#name => FMProperty',
		'#deadline => FMProperty',
		'#department => FMOne type: #CmpDepartment opposite: #projects',
		'#employees => FMMany type: #CmpEmployee opposite: #projects'
	],
	#category : 'FamixMetamodelBulder-Generated-Entities',
	#package : 'FamixMetamodelBulder-Generated',
	#tag : 'Entities'
}

{ #category : 'meta' }
CmpProject class >> annotation [

	<FMClass: #Project super: #CmpEntity>
	<package: #'FamixMetamodelBulder-Generated'>
	<generated>
	^ self
]

{ #category : 'adding' }
CmpProject >> addEmployee: anObject [
	<generated>
	^ self employees add: anObject
]

{ #category : 'accessing' }
CmpProject >> deadline [

	<FMProperty: #deadline type: #String>
	<generated>
	^ deadline
]

{ #category : 'accessing' }
CmpProject >> deadline: anObject [
	<generated>
	deadline := anObject
]

{ #category : 'accessing' }
CmpProject >> department [
	"Relation named: #department type: #CmpDepartment opposite: #projects"

	<generated>
	<container>
	^ department
]

{ #category : 'accessing' }
CmpProject >> department: anObject [

	<generated>
	department := anObject
]

{ #category : 'navigation' }
CmpProject >> departmentGroup [
	<generated>
	<navigation: 'Department'>
	^ MooseSpecializedGroup with: self department
]

{ #category : 'accessing' }
CmpProject >> employees [
	"Relation named: #employees type: #CmpEmployee opposite: #projects"

	<generated>
	^ employees
]

{ #category : 'accessing' }
CmpProject >> employees: anObject [

	<generated>
	employees value: anObject
]

{ #category : 'accessing' }
CmpProject >> name [

	<FMProperty: #name type: #String>
	<generated>
	^ name
]

{ #category : 'accessing' }
CmpProject >> name: anObject [
	<generated>
	name := anObject
]
