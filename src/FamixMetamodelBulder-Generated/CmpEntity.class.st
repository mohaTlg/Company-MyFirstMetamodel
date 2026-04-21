Class {
	#name : 'CmpEntity',
	#superclass : 'MooseEntity',
	#category : 'FamixMetamodelBulder-Generated-Entities',
	#package : 'FamixMetamodelBulder-Generated',
	#tag : 'Entities'
}

{ #category : 'meta' }
CmpEntity class >> annotation [

	<FMClass: #Entity super: #MooseEntity>
	<package: #'FamixMetamodelBulder-Generated'>
	<generated>
	<abstract>
	^ self
]

{ #category : 'testing' }
CmpEntity class >> isAbstract [

	<generated>
	^ self == CmpEntity
]

{ #category : 'meta' }
CmpEntity class >> metamodel [

	<generated>
	^ CmpModel metamodel
]
