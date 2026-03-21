@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'interface view for course'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZI_COURSE_CDS_M as select from zcourse_t_m
{
    key course_id as CourseId,
    course_name as CourseName,
    credits as Credits
}
