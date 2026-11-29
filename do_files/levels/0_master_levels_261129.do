/* Project info
   ECON 490 team project | 0_master_levels_261129.do
   level-level poster specification on the OECD childcare panel
   run this one first and keep the cd line pointed at the project root */

clear

/* Directory settings, where each global points */
********************* * Directory Settings ***********************

capture noisily cd "C:\Users\Hansen\UBC\ECON 490 003 2026W1 Seminar in Applied Economics - 2_Team\econ490_project"
capture noisily dir

global proj_main "."
global level_datadir "${proj_main}/data_final"
global level_dodir "${proj_main}/do_files/levels"
global level_logdir "${proj_main}/log_files"
global level_tabledir "${proj_main}/poster/levels_261129"
global level_figdir "${proj_main}/poster/levels_261129"

/* Project settings, the run switch */
********************* * Project Settings ***********************

global run_level_build = 1
global run_level_results = 1
global run_level_tables = 1
global run_level_checks = 1
global run_level_figures = 1

/* one log for the whole level run */
capture log close
capture noisily log using "${level_logdir}/econ490_levels_261129.log", text replace

/* run the numbered files in order */
if ${run_level_build}==1 {
    capture noisily do "${level_dodir}/1_build_levels_261129.do"
}
if ${run_level_results}==1 {
    capture noisily do "${level_dodir}/2_results_levels_261129.do"
}
if ${run_level_tables}==1 {
    capture noisily do "${level_dodir}/3_tables_levels_261129.do"
}
if ${run_level_checks}==1 {
    capture noisily do "${level_dodir}/4_checks_levels_261129.do"
}
if ${run_level_figures}==1 {
    capture noisily do "${level_dodir}/5_figures_levels_261129.do"
}

capture log close
