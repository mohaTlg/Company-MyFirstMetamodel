"
## Relations
======================

### Parents
| Relation | Origin | Opposite | Type | Comment |
|---|
| `company` | `CmpEmployee` | `employees` | `CmpCompany` | |

### Other
| Relation | Origin | Opposite | Type | Comment |
|---|
| `department` | `CmpEmployee` | `employees` | `CmpDepartment` | |
| `manager` | `CmpEmployee` | `subordinates` | `CmpEmployee` | |
| `projects` | `CmpEmployee` | `employees` | `CmpProject` | |
| `subordinates` | `CmpEmployee` | `manager` | `CmpEmployee` | |


## Properties
======================

| Name | Type | Default value | Comment |
|---|
| `name` | `String` | nil | |
| `position` | `String` | nil | |
| `salary` | `Number` | nil | |

"
Class {
	#name : 'CmpEmployee',
	#superclass : 'CmpEntity',
	#instVars : [
		'#name => FMProperty',
		'#salary => FMProperty',
		'#position => FMProperty',
		'#company => FMOne type: #CmpCompany opposite: #employees',
		'#department => FMOne type: #CmpDepartment opposite: #employees',
		'#projects => FMMany type: #CmpProject opposite: #employees',
		'#subordinates => FMMany type: #CmpEmployee opposite: #manager',
		'#manager => FMOne type: #CmpEmployee opposite: #subordinates'
	],
	#category : 'FamixMetamodelBulder-Generated-Entities',
	#package : 'FamixMetamodelBulder-Generated',
	#tag : 'Entities'
}

{ #category : 'meta' }
CmpEmployee class >> annotation [

	<FMClass: #Employee super: #CmpEntity>
	<package: #'FamixMetamodelBulder-Generated'>
	<generated>
	^ self
]

{ #category : 'adding' }
CmpEmployee >> addProject: anObject [
	<generated>
	^ self projects add: anObject
]

{ #category : 'adding' }
CmpEmployee >> addSubordinate: anObject [
	<generated>
	^ self subordinates add: anObject
]

{ #category : 'accessing' }
CmpEmployee >> company [
	"Relation named: #company type: #CmpCompany opposite: #employees"

	<generated>
	<container>
	^ company
]

{ #category : 'accessing' }
CmpEmployee >> company: anObject [

	<generated>
	company := anObject
]

{ #category : 'navigation' }
CmpEmployee >> companyGroup [
	<generated>
	<navigation: 'Company'>
	^ MooseSpecializedGroup with: self company
]

{ #category : 'accessing' }
CmpEmployee >> department [
	"Relation named: #department type: #CmpDepartment opposite: #employees"

	<generated>
	^ department
]

{ #category : 'accessing' }
CmpEmployee >> department: anObject [

	<generated>
	department := anObject
]

{ #category : 'accessing' }
CmpEmployee >> manager [
	"Relation named: #manager type: #CmpEmployee opposite: #subordinates"

	<generated>
	^ manager
]

{ #category : 'accessing' }
CmpEmployee >> manager: anObject [

	<generated>
	manager := anObject
]

{ #category : 'accessing' }
CmpEmployee >> name [

	<FMProperty: #name type: #String>
	<generated>
	^ name
]

{ #category : 'accessing' }
CmpEmployee >> name: anObject [
	<generated>
	name := anObject
]

{ #category : 'accessing' }
CmpEmployee >> position [

	<FMProperty: #position type: #String>
	<generated>
	^ position
]

{ #category : 'accessing' }
CmpEmployee >> position: anObject [
	<generated>
	position := anObject
]

{ #category : 'accessing' }
CmpEmployee >> projects [
	"Relation named: #projects type: #CmpProject opposite: #employees"

	<generated>
	<derived>
	^ projects
]

{ #category : 'accessing' }
CmpEmployee >> projects: anObject [

	<generated>
	projects value: anObject
]

{ #category : 'accessing' }
CmpEmployee >> salary [

	<FMProperty: #salary type: #Number>
	<generated>
	^ salary
]

{ #category : 'accessing' }
CmpEmployee >> salary: anObject [
	<generated>
	salary := anObject
]

{ #category : 'accessing' }
CmpEmployee >> subordinates [
	"Relation named: #subordinates type: #CmpEmployee opposite: #manager"

	<generated>
	<derived>
	^ subordinates
]

{ #category : 'accessing' }
CmpEmployee >> subordinates: anObject [

	<generated>
	subordinates value: anObject
]
