"
## Relations
======================

### Parents
| Relation | Origin | Opposite | Type | Comment |
|---|
| `company` | `CmpDepartment` | `departments` | `CmpCompany` | |

### Children
| Relation | Origin | Opposite | Type | Comment |
|---|
| `projects` | `CmpDepartment` | `department` | `CmpProject` | |

### Other
| Relation | Origin | Opposite | Type | Comment |
|---|
| `employees` | `CmpDepartment` | `department` | `CmpEmployee` | |


## Properties
======================

| Name | Type | Default value | Comment |
|---|
| `budget` | `Number` | nil | |
| `name` | `String` | nil | |

"
Class {
	#name : 'CmpDepartment',
	#superclass : 'CmpEntity',
	#instVars : [
		'#name => FMProperty',
		'#budget => FMProperty',
		'#company => FMOne type: #CmpCompany opposite: #departments',
		'#employees => FMMany type: #CmpEmployee opposite: #department',
		'#projects => FMMany type: #CmpProject opposite: #department'
	],
	#category : 'FamixMetamodelBulder-Generated-Entities',
	#package : 'FamixMetamodelBulder-Generated',
	#tag : 'Entities'
}

{ #category : 'meta' }
CmpDepartment class >> annotation [

	<FMClass: #Department super: #CmpEntity>
	<package: #'FamixMetamodelBulder-Generated'>
	<generated>
	^ self
]

{ #category : 'adding' }
CmpDepartment >> addEmployee: anObject [
	<generated>
	^ self employees add: anObject
]

{ #category : 'adding' }
CmpDepartment >> addProject: anObject [
	<generated>
	^ self projects add: anObject
]

{ #category : 'accessing' }
CmpDepartment >> budget [

	<FMProperty: #budget type: #Number>
	<generated>
	^ budget
]

{ #category : 'accessing' }
CmpDepartment >> budget: anObject [
	<generated>
	budget := anObject
]

{ #category : 'accessing' }
CmpDepartment >> company [
	"Relation named: #company type: #CmpCompany opposite: #departments"

	<generated>
	<container>
	^ company
]

{ #category : 'accessing' }
CmpDepartment >> company: anObject [

	<generated>
	company := anObject
]

{ #category : 'navigation' }
CmpDepartment >> companyGroup [
	<generated>
	<navigation: 'Company'>
	^ MooseSpecializedGroup with: self company
]

{ #category : 'accessing' }
CmpDepartment >> employees [
	"Relation named: #employees type: #CmpEmployee opposite: #department"

	<generated>
	<derived>
	^ employees
]

{ #category : 'accessing' }
CmpDepartment >> employees: anObject [

	<generated>
	employees value: anObject
]

{ #category : 'accessing' }
CmpDepartment >> name [

	<FMProperty: #name type: #String>
	<generated>
	^ name
]

{ #category : 'accessing' }
CmpDepartment >> name: anObject [
	<generated>
	name := anObject
]

{ #category : 'accessing' }
CmpDepartment >> projects [
	"Relation named: #projects type: #CmpProject opposite: #department"

	<generated>
	<derived>
	^ projects
]

{ #category : 'accessing' }
CmpDepartment >> projects: anObject [

	<generated>
	projects value: anObject
]

{ #category : 'navigation' }
CmpDepartment >> projectsGroup [
	<generated>
	<navigation: 'Projects'>
	^ MooseSpecializedGroup withAll: self projects asSet
]
