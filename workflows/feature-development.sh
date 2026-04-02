#!/bin/bash
# Feature Development Workflow using Multi-Agent Framework
# Demonstrates iterative feedback loop between Project Manager, Graphic Designer, and DevOps

set -e

echo "=== Multi-Agent Feature Development Workflow ==="
echo "Starting iterative development cycle..."

# Configuration
PROJECT_NAME="feature-workflow-demo"
MAX_ITERATIONS=3
CURRENT_ITERATION=0

# Simulate agent interactions
while [ $CURRENT_ITERATION -lt $MAX_ITERATIONS ]; do
  CURRENT_ITERATION=$((CURRENT_ITERATION + 1))
  echo "\n--- Iteration $CURRENT_ITERATION/$MAX_ITERATIONS ---"
  
  # Phase 1: Project Manager breaks down requirements
  echo "[Project Manager] Analyzing requirements and creating task breakdown..."
  opencode run --skill requirements-analysis \
    --param project_type=web \
    --param complexity=medium \
    --param stakeholder_involvement=high \
    "Create a user profile management feature with registration, login, and password reset"
  
  # Phase 2: Graphic Designer creates UI/UX designs
  echo "[Graphic Designer] Creating wireframes and design specifications..."
  opencode agent graphic-designer \
    "Create wireframes and design specs for user profile management feature:\n- Registration form\n- Login form\n- Password reset flow\n- User profile dashboard\n- Ensure WCAG 2.1 AA accessibility compliance"
  
  # Phase 3: DevOps reviews technical feasibility
  echo "[DevOps] Reviewing technical feasibility and creating implementation plan..."
  opencode agent devops \
    "Review the user profile management feature designs for technical feasibility:\n- Identify infrastructure requirements\n- Plan CI/CD pipeline setup\n- Outline security considerations\n- Suggest technology stack (Node.js/Express or Rails)\n- Create deployment strategy"
  
  # Phase 4: Project Manager facilitates feedback and decides next steps
  echo "[Project Manager] Facilitating feedback loop and decision making..."
  opencode run --skill task-breakdown \
    --param methodology=agile \
    --param timeboxing=true \
    --param estimation_unit=hours \
    "Based on feedback from Graphic Designer and DevOps agents, create refined task list for user profile management feature"
  
  # Check if we should continue iterating
  if [ $CURRENT_ITERATION -lt $MAX_ITERATIONS ]; then
    echo "Checking if another iteration is needed..."
    # In a real implementation, this would check for unresolved issues or requested changes
    echo "Simulation: Continuing to next iteration based on feedback refinement needs"
  else
    echo "Reached maximum iterations. Workflow complete."
  fi
done

echo "\n=== Workflow Completed ==="
echo "Final deliverables ready for implementation phase"