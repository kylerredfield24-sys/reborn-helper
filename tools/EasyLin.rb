# EasyLin.rb - for the final Lin fights in the New World only: no field effect, and her team is Lv 65.
# Every other battle is untouched. Delete this file after you beat her.

module EasyLin
  FIGHTS = [["LIN", 2], ["LIN", 3], ["CHILDLIN", 0]]
  def self.on?(type, id) FIGHTS.include?([type.to_s.upcase, id.to_i]) end
end

if !Object.private_method_defined?(:easylin_pbLoadTrainer) && Object.private_method_defined?(:pbLoadTrainer)
  Object.send(:alias_method, :easylin_pbLoadTrainer, :pbLoadTrainer)
  def pbLoadTrainer(type, name, id = 0, *a)
    ret = easylin_pbLoadTrainer(type, name, id, *a)
    begin
      if EasyLin.on?(type, id) && ret && ret[2]
        ret[2].each { |p| next if !p; p.level = 65; p.calcStats; p.hp = p.totalhp }
      end
    rescue
    end
    ret
  end
end

if !Object.private_method_defined?(:easylin_pbTrainerBattle) && Object.private_method_defined?(:pbTrainerBattle)
  Object.send(:alias_method, :easylin_pbTrainerBattle, :pbTrainerBattle)
  def pbTrainerBattle(trainerid, trainername, endspeech = nil, doublebattle = false, trainerparty = 0, *a, **kw)
    ($game_variables[:Forced_Field_Effect] = :INDOOR) if EasyLin.on?(trainerid, trainerparty) rescue nil
    easylin_pbTrainerBattle(trainerid, trainername, endspeech, doublebattle, trainerparty, *a, **kw)
  end
end
