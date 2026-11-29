output "report_url" {
  description = "url report"
  value       = "http://localhost:${var.report_port}"
}

output "student_id_last4" {
  description = "last4 of student id"
  value       = var.student_id_last4
}
