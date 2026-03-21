@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'interface view for student'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@Search.searchable: true
define root view entity ZI_STUDENT_CDS_M
  as select from zstudent_t_m
  composition [0..*] of ZI_REGI_CDS_M as _Registration
{
  key student_id                 as StudentId,
      @ObjectModel.text.element: ['Name']
      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.7
      name                       as Name,
      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.7
      email                      as Email,
      @Semantics.systemDateTime.createdAt: true
      created_at                 as CreatedAt,
      last_changed_at            as LastChangedAt,


      _Registration
}
