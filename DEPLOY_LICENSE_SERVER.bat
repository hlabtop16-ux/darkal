@echo off
cd /d "%~dp0"
where supabase >nul 2>nul
if errorlevel 1 (
  echo Supabase CLI is required. Install it, then run: supabase login
  pause
  exit /b 1
)
supabase link --project-ref ugsnlphjqccyucbofjsd
if errorlevel 1 goto failed
supabase db push
if errorlevel 1 goto failed
supabase functions deploy license --project-ref ugsnlphjqccyucbofjsd
if errorlevel 1 goto failed
echo License server deployed. You can now build the application with BUILD_EXE.bat.
pause
exit /b 0
:failed
echo License server deployment failed. Review the Supabase CLI output above.
pause
exit /b 1
