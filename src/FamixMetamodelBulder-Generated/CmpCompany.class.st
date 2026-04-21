"
## Relations
======================

### Children
| Relation | Origin | Opposite | Type | Comment |
|---|
| `departments` | `CmpCompany` | `company` | `CmpDepartment` | |
| `employees` | `CmpCompany` | `company` | `CmpEmployee` | |



"
Class {
	#name : 'CmpCompany',
	#superclass : 'CmpEntity',
	#instVars : [
		'#departments => FMMany type: #CmpDepartment opposite: #company',
		'#employees => FMMany type: #CmpEmployee opposite: #company'
	],
	#category : 'FamixMetamodelBulder-Generated-Entities',
	#package : 'FamixMetamodelBulder-Generated',
	#tag : 'Entities'
}

{ #category : 'meta' }
CmpCompany class >> annotation [

	<FMClass: #Company super: #CmpEntity>
	<package: #'FamixMetamodelBulder-Generated'>
	<generated>
	^ self
]

{ #category : 'adding' }
CmpCompany >> addDepartment: anObject [
	<generated>
	^ self departments add: anObject
]

{ #category : 'adding' }
CmpCompany >> addEmployee: anObject [
	<generated>
	^ self employees add: anObject
]

{ #category : 'accessing' }
CmpCompany >> departments [
	"Relation named: #departments type: #CmpDepartment opposite: #company"

	<generated>
	<derived>
	^ departments
]

{ #category : 'accessing' }
CmpCompany >> departments: anObject [

	<generated>
	departments value: anObject
]

{ #category : 'navigation' }
CmpCompany >> departmentsGroup [
	<generated>
	<navigation: 'Departments'>
	^ MooseSpecializedGroup withAll: self departments asSet
]

{ #category : 'accessing' }
CmpCompany >> employees [
	"Relation named: #employees type: #CmpEmployee opposite: #company"

	<generated>
	<derived>
	^ employees
]

{ #category : 'accessing' }
CmpCompany >> employees: anObject [

	<generated>
	employees value: anObject
]

{ #category : 'navigation' }
CmpCompany >> employeesGroup [
	<generated>
	<navigation: 'Employees'>
	^ MooseSpecializedGroup withAll: self employees asSet
]
