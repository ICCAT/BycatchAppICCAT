#-------------------------------
#module data checks setup
#-------------------------------

############# SERVER #############


designResults_SERVER <- function(id, inputSpecifications, outDir, res_prefix){
  moduleServer(
    id,
    function(input, output, session){
      ns <- session$ns
      
      observe({
        shinyjs::toggle("warningPanelToggle", condition = !inputSpecifications())  
      }) 
        
      # output$report_ui <- renderUI({
      #   req(inputSpecifications())
      #   all_files <- data.frame(nm = list.files(outDir, recursive = TRUE, full.names = TRUE))
      #   src <- all_files %>%
      #     filter(stringr::str_detect(nm, pattern = "DesignResults.html"))
      # 
      #   if(NROW(src) > 0) {
      #     return(
      #       tagList(
      #         div(
      #           style = "margin: 10px 0px; border: 1px solid #ADB5BD; border-radius: 5px; padding: 10px; background: white;",
      #           tags$iframe(
      #             src = base64enc::dataURI(file=src$nm, mime="text/html; charset=UTF-8"),
      #             style="border:0; width:100%; height: 10000px;"
      #           )
      #         )
      #       )
      #     )
      #   }
      # })
      
      output$report_ui <- renderUI({
        req(inputSpecifications())
        
        all_files <- list.files(
          outDir,
          pattern = "DesignResults\\.html$",
          recursive = TRUE,
          full.names = TRUE
        )
        req(length(all_files) > 0)
        
        latest_file <- all_files[which.max(file.info(all_files)$mtime)]
        
        base_norm <- normalizePath(outDir, winslash = "/", mustWork = TRUE)
        file_norm <- normalizePath(latest_file, winslash = "/", mustWork = TRUE)
        rel_path  <- sub(paste0("^", base_norm, "/?"), "", file_norm, fixed = FALSE)
        
        # Do NOT wrap this in session$ns()
        iframe_src <- paste0(res_prefix, "/", rel_path, "?t=", as.numeric(Sys.time()))
        
        div(
          style = "margin: 10px 0px; border: 1px solid #ADB5BD; border-radius: 5px; padding: 10px; background: white;",
          # tags$iframe(
          #   src = iframe_src,
          #   style = "border: 0; width: 100%; height: 10000px;"
          # )
          tags$iframe(
            src = iframe_src,
            style = "border: 0; width: 100%; height: 600px;",
            scrolling = "no",
            onload = "this.style.height = (this.contentWindow.document.documentElement.scrollHeight + 20) + 'px';"
          )
        )
      })
      
    }
  )
}

