CREATE TABLE "student_subject_targets" (
	"id" serial PRIMARY KEY,
	"student_id" integer NOT NULL,
	"subject_id" integer NOT NULL,
	"min_score" text NOT NULL,
	"updated_at" timestamp DEFAULT now(),
	CONSTRAINT "student_subject_targets_student_id_subject_id_unique" UNIQUE("student_id","subject_id")
);
--> statement-breakpoint
ALTER TABLE "student_subject_targets" ADD CONSTRAINT "student_subject_targets_student_id_students_id_fkey" FOREIGN KEY ("student_id") REFERENCES "students"("id") ON DELETE CASCADE;--> statement-breakpoint
ALTER TABLE "student_subject_targets" ADD CONSTRAINT "student_subject_targets_subject_id_subjects_id_fkey" FOREIGN KEY ("subject_id") REFERENCES "subjects"("id") ON DELETE CASCADE;