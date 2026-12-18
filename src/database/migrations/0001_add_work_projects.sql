ALTER TABLE "projects" DROP CONSTRAINT "CHK_projects_category";--> statement-breakpoint
ALTER TABLE "projects" DROP CONSTRAINT "CHK_projects_template";--> statement-breakpoint
ALTER TABLE "projects" ADD CONSTRAINT "CHK_projects_work_pair" CHECK (("projects"."category" = 'work') = ("projects"."template" = 'work'));--> statement-breakpoint
ALTER TABLE "projects" ADD CONSTRAINT "CHK_projects_work_slug" CHECK ("projects"."category" <> 'work' OR "projects"."slug" <> 'etc');--> statement-breakpoint
ALTER TABLE "projects" ADD CONSTRAINT "CHK_projects_category" CHECK ("projects"."category" IN ('major', 'side', 'etc', 'work'));--> statement-breakpoint
ALTER TABLE "projects" ADD CONSTRAINT "CHK_projects_template" CHECK ("projects"."template" IN ('case-study', 'changelog', 'none', 'work'));