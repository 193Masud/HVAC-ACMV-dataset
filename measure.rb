# *******************************************************************************
# OpenStudio(R), Copyright (c) Alliance for Sustainable Energy, LLC.
# *******************************************************************************

# Damper Leakage Fault - Fixed Version
class AHUDamperLeakageFault < OpenStudio::Measure::ModelMeasure
  
  def name
    return 'AHU Damper Leakage Fault'
  end
  
  def description
    return 'Simulates outdoor air damper leakage by setting a minimum OA flow rate. This increases cooling load in hot climates.'
  end
  
  def modeler_description
    return 'Sets the Controller:OutdoorAir minimum outdoor air schedule to force a minimum leakage percentage even when economizer is off.'
  end
  
  def arguments(model)
    args = OpenStudio::Measure::OSArgumentVector.new
    
    leakage_choices = OpenStudio::StringVector.new
    leakage_choices << "5% - Minor Leakage"
    leakage_choices << "10% - Light Leakage"
    leakage_choices << "15% - Moderate Leakage"
    leakage_choices << "20% - Significant Leakage"
    leakage_choices << "30% - Severe Leakage"
    leakage_choices << "40% - Very Severe Leakage"
    leakage_choices << "50% - Extreame Leakage"
    
    leakage = OpenStudio::Measure::OSArgument.makeChoiceArgument('leakage_level', leakage_choices, true)
    leakage.setDisplayName('Damper Leakage Level')
    leakage.setDescription('Percentage of design airflow that leaks through damper when closed')
    leakage.setDefaultValue("15% - Moderate Leakage")
    args << leakage
    
    return args
  end
  
  def run(model, runner, user_arguments)
    super(model, runner, user_arguments)
    
    if !runner.validateUserArguments(arguments(model), user_arguments)
      return false
    end
    
    # Get leakage percentage
    leakage_str = runner.getStringArgumentValue('leakage_level', user_arguments)
    
    leakage_percent = case leakage_str
    when "5% - Minor Leakage"
      5
    when "10% - Light Leakage"
      10
    when "15% - Moderate Leakage"
      15
    when "20% - Significant Leakage"
      20
    when "30% - Severe Leakage"
      30
    when "40% - Very Severe Leakage"
      40
    when "50% - Extreame Leakage"
      50
    end
    
    leakage_fraction = leakage_percent / 100.0
    
    # Get all air loops
    air_loops = model.getAirLoopHVACs
    
    runner.registerInitialCondition("Found #{air_loops.size} air loop(s) in model.")
    
    if air_loops.empty?
      runner.registerAsNotApplicable('No air loops found in model.')
      return true
    end
    
    # Apply to each air loop
    modified_loops = 0
    air_loops.each do |air_loop|
      
      # Get outdoor air system
      oa_system = air_loop.airLoopHVACOutdoorAirSystem
      
      if oa_system.is_initialized
        oa_system = oa_system.get
        oa_controller = oa_system.getControllerOutdoorAir
        
        # Create leakage schedule (always on)
        leakage_schedule = OpenStudio::Model::ScheduleConstant.new(model)
        leakage_schedule.setName("Damper_Leakage_#{leakage_percent}pct")
        leakage_schedule.setValue(leakage_fraction)
        
        # Set minimum OA fraction to leakage level
        oa_controller.setMinimumFractionofOutdoorAirSchedule(leakage_schedule)
        
        # Log what was done
        runner.registerInfo("Applied #{leakage_percent}% damper leakage to air loop: #{air_loop.name}")
        runner.registerInfo("  - Minimum OA fraction set to #{leakage_fraction}")
        
        modified_loops += 1
      else
        runner.registerWarning("Air loop '#{air_loop.name}' has no outdoor air system - skipping")
      end
    end
    
    # Report final condition
    if modified_loops > 0
      runner.registerFinalCondition("Successfully applied #{leakage_percent}% damper leakage fault to #{modified_loops} air loop(s).")
      return true
    else
      runner.registerAsNotApplicable('No air loops with outdoor air systems found.')
      return true
    end
    
  end
  
end

# Register the measure
AHUDamperLeakageFault.new.registerWithApplication