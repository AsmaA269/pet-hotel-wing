#Explain DRIFT outputs:
| What changed? | How the plan showed it | Fix I chose | Why? |
|---|---|---|---|
| HTTPS-only was disabled. | "~ https_traffic_only_enabled = true -> false"(~ in-place change) | Revert it using "terraform apply" | To restore HTTPS security |
| The "cleaned_by" tag was added. |"+ "cleaned_by" = "asma"" (+ in the refresh-only plan), then "- "cleaned_by" = "asma" -> null" (- in the normal plan. | Accept the tag in the Terraform code by doing marge | To keep the added tag managed by Terraform and but it as a part of terraform configuration|
| rg-<your wing>-shed resource group was created manually. | Not shown in terraform plan befor add the import block,then plan showed "1 to import" | Import it using an import block | To manage the new existing resource with Terraform. |