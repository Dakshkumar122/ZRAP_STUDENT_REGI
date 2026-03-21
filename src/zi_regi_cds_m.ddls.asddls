@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'interface view for registration'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZI_REGI_CDS_M
  as select from zregi_t_m

  association        to parent ZI_STUDENT_CDS_M as _Student on $projection.StudentId = _Student.StudentId
  association [0..1] to ZI_COURSE_CDS_M         as _Course  on $projection.CourseId = _Course.CourseId


  association [0..*] to ZVH_REGI_STATUS         as _Status  on $projection.Status = _Status.Vlaue
{
  key reg_id     as RegId,
      student_id as StudentId,
      course_id  as CourseId,
      reg_date   as RegDate,
      status     as Status,


      //association
      _Student,
      _Course.CourseName as CourseName,
      _Course.Credits as Credits,
      _Status
}
