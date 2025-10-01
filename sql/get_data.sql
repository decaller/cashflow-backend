SELECT
  "source"."type" AS "type",
  "source"."Dept - Department__nama" AS "Dept - Department__nama",
  "source"."Kiraan - Account__code" AS "Kiraan - Account__code",
  "source"."Kiraan - Account__nama" AS "Kiraan - Account__nama",
  "source"."tanggal" AS "tanggal",
  "source"."tanggal_2" AS "tanggal_2",
  "source"."tanggal_3" AS "tanggal_3",
  "source"."Job - Project__namapekerjaan" AS "Job - Project__namapekerjaan",
  "source"."sum" AS "sum"
FROM
  (
    SELECT
      "public"."g_jurnal"."type" AS "type",
      "Dept - Department"."nama" AS "Dept - Department__nama",
      "Kiraan - Account"."code" AS "Kiraan - Account__code",
      "Kiraan - Account"."nama" AS "Kiraan - Account__nama",
      CAST(
        DATE_TRUNC('month', "public"."g_jurnal"."tanggal") AS date
      ) AS "tanggal",
      CAST(
        (
          CAST(
            DATE_TRUNC(
              'week',
              CAST(
                ("public"."g_jurnal"."tanggal" + INTERVAL '1 day') AS date
              )
            ) AS date
          ) + INTERVAL '-1 day'
        ) AS date
      ) AS "tanggal_2",
      CEIL(
        (
          CAST(
            extract(
              doy
              from
                CAST(
                  (
                    CAST(
                      DATE_TRUNC(
                        'week',
                        CAST(
                          ("public"."g_jurnal"."tanggal" + INTERVAL '1 day') AS date
                        )
                      ) AS date
                    ) + INTERVAL '-1 day'
                  ) AS date
                )
            ) AS integer
          ) / 7.0
        )
      ) AS "tanggal_3",
      "Job - Project"."namapekerjaan" AS "Job - Project__namapekerjaan",
      SUM("public"."g_jurnal"."total_amount") AS "sum"
    FROM
      "public"."g_jurnal"
     
LEFT JOIN (
        SELECT
          "public"."jurnal"."id" AS "id",
          "public"."jurnal"."global_line_number" AS "global_line_number",
          "public"."jurnal"."line_number" AS "line_number",
          "public"."jurnal"."transaction_id" AS "transaction_id",
          "public"."jurnal"."parent_id" AS "parent_id",
          "public"."jurnal"."department_id" AS "department_id",
          "public"."jurnal"."project_id" AS "project_id",
          "public"."jurnal"."note_id" AS "note_id",
          "public"."jurnal"."account_id" AS "account_id",
          "public"."jurnal"."cost_code_id" AS "cost_code_id",
          "public"."jurnal"."currency_id" AS "currency_id",
          "public"."jurnal"."nilaikurs" AS "nilaikurs",
          "public"."jurnal"."debit_a" AS "debit_a",
          "public"."jurnal"."kredit_a" AS "kredit_a",
          "public"."jurnal"."debit" AS "debit",
          "public"."jurnal"."kredit" AS "kredit",
          "public"."jurnal"."note" AS "note"
        FROM
          "public"."jurnal"
      ) AS "Jurnal" ON "public"."g_jurnal"."id" = "Jurnal"."transaction_id"
      LEFT JOIN (
        SELECT
          "public"."kiraan"."id" AS "id",
          "public"."kiraan"."code" AS "code",
          "public"."kiraan"."nama" AS "nama",
          "public"."kiraan"."aliasnama" AS "aliasnama",
          "public"."kiraan"."is_cash" AS "is_cash",
          "public"."kiraan"."is_active" AS "is_active",
          "public"."kiraan"."currency_id" AS "currency_id",
          "public"."kiraan"."subclassification_id" AS "subclassification_id",
          "public"."kiraan"."created_by_user_id" AS "created_by_user_id",
          "public"."kiraan"."created_at" AS "created_at",
          "public"."kiraan"."updated_by_user_id" AS "updated_by_user_id",
          "public"."kiraan"."tanggaledit" AS "tanggaledit",
          "public"."kiraan"."deleted_at" AS "deleted_at",
          "public"."kiraan"."restricted_departments" AS "restricted_departments",
          "public"."kiraan"."other_field" AS "other_field",
          "public"."kiraan"."migrate_version" AS "migrate_version"
        FROM
          "public"."kiraan"
      ) AS "Kiraan - Account" ON "Jurnal"."account_id" = "Kiraan - Account"."id"
      LEFT JOIN (
        SELECT
          "public"."job"."project_id" AS "project_id",
          "public"."job"."id" AS "id",
          "public"."job"."namapekerjaan" AS "namapekerjaan",
          "public"."job"."keterangan" AS "keterangan",
          "public"."job"."is_active" AS "is_active",
          "public"."job"."tanggalmulai" AS "tanggalmulai",
          "public"."job"."tanggalselesai" AS "tanggalselesai",
          "public"."job"."tanggalrencanaselesai" AS "tanggalrencanaselesai",
          "public"."job"."persenselesai" AS "persenselesai",
          "public"."job"."kontak" AS "kontak",
          "public"."job"."customer_id" AS "customer_id",
          "public"."job"."manager_id" AS "manager_id",
          "public"."job"."status_id" AS "status_id",
          "public"."job"."is_selectable" AS "is_selectable",
          "public"."job"."is_parent" AS "is_parent",
          "public"."job"."parent_id" AS "parent_id",
          "public"."job"."created_by_user_id" AS "created_by_user_id",
          "public"."job"."created_at" AS "created_at",
          "public"."job"."updated_by_user_id" AS "updated_by_user_id",
          "public"."job"."tanggaledit" AS "tanggaledit",
          "public"."job"."deleted_at" AS "deleted_at",
          "public"."job"."other_fields" AS "other_fields",
          "public"."job"."attachments" AS "attachments",
          "public"."job"."migrate_version" AS "migrate_version"
        FROM
          "public"."job"
      ) AS "Job - Project" ON "public"."g_jurnal"."project_id" = "Job - Project"."project_id"
      LEFT JOIN (
        SELECT
          "public"."dept"."id" AS "id",
          "public"."dept"."deptid" AS "deptid",
          "public"."dept"."nama" AS "nama",
          "public"."dept"."is_profit_center" AS "is_profit_center",
          "public"."dept"."is_pos" AS "is_pos",
          "public"."dept"."is_active" AS "is_active",
          "public"."dept"."is_selectable" AS "is_selectable",
          "public"."dept"."is_parent" AS "is_parent",
          "public"."dept"."parent_id" AS "parent_id",
          "public"."dept"."manager_id" AS "manager_id",
          "public"."dept"."setting" AS "setting",
          "public"."dept"."created_by_user_id" AS "created_by_user_id",
          "public"."dept"."created_at" AS "created_at",
          "public"."dept"."updated_by_user_id" AS "updated_by_user_id",
          "public"."dept"."tanggaledit" AS "tanggaledit",
          "public"."dept"."deleted_at" AS "deleted_at",
          "public"."dept"."addresses" AS "addresses",
          "public"."dept"."phones" AS "phones",
          "public"."dept"."emails" AS "emails",
          "public"."dept"."contact_persons" AS "contact_persons",
          "public"."dept"."other_fields" AS "other_fields",
          "public"."dept"."migrate_version" AS "migrate_version"
        FROM
          "public"."dept"
      ) AS "Dept - Department" ON "public"."g_jurnal"."department_id" = "Dept - Department"."id"
   
WHERE
      ("public"."g_jurnal"."status" = 'approved')
     
   AND ("Jurnal"."line_number" = 1)
   
GROUP BY
      "public"."g_jurnal"."type",
      "Dept - Department"."nama",
      "Kiraan - Account"."code",
      "Kiraan - Account"."nama",
      CAST(
        DATE_TRUNC('month', "public"."g_jurnal"."tanggal") AS date
      ),
      CAST(
        (
          CAST(
            DATE_TRUNC(
              'week',
              CAST(
                ("public"."g_jurnal"."tanggal" + INTERVAL '1 day') AS date
              )
            ) AS date
          ) + INTERVAL '-1 day'
        ) AS date
      ),
      CEIL(
        (
          CAST(
            extract(
              doy
              from
                CAST(
                  (
                    CAST(
                      DATE_TRUNC(
                        'week',
                        CAST(
                          ("public"."g_jurnal"."tanggal" + INTERVAL '1 day') AS date
                        )
                      ) AS date
                    ) + INTERVAL '-1 day'
                  ) AS date
                )
            ) AS integer
          ) / 7.0
        )
      ),
      "Job - Project"."namapekerjaan"
   
ORDER BY
      "public"."g_jurnal"."type" ASC,
      "Dept - Department"."nama" ASC,
      "Kiraan - Account"."code" ASC,
      "Kiraan - Account"."nama" ASC,
      CAST(
        DATE_TRUNC('month', "public"."g_jurnal"."tanggal") AS date
      ) ASC,
      CAST(
        (
          CAST(
            DATE_TRUNC(
              'week',
              CAST(
                ("public"."g_jurnal"."tanggal" + INTERVAL '1 day') AS date
              )
            ) AS date
          ) + INTERVAL '-1 day'
        ) AS date
      ) ASC,
      CEIL(
        (
          CAST(
            extract(
              doy
              from
                CAST(
                  (
                    CAST(
                      DATE_TRUNC(
                        'week',
                        CAST(
                          ("public"."g_jurnal"."tanggal" + INTERVAL '1 day') AS date
                        )
                      ) AS date
                    ) + INTERVAL '-1 day'
                  ) AS date
                )
            ) AS integer
          ) / 7.0
        )
      ) ASC,
      "Job - Project"."namapekerjaan" ASC
  ) AS "source"
LIMIT ALL