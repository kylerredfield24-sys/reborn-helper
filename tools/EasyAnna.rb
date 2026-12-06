# EasyAnna.rb - for the Elite Four fight with Anna only: no Starlight field, and her team is Lv 85.
# Every other battle is untouched. Delete this file after you beat her.

module EasyAnna
  def self.on?(type, id) type.to_s.upcase == "ANNA" && id.to_i == 0 end
end

if !Object.private_method_defined?(:easyanna_pbLoadTrainer) && Object.private_method_defined?(:pbLoadTrainer)
  Object.send(:alias_method, :easyanna_pbLoadTrainer, :pbLoadTrainer)
  def pbLoadTrainer(type, name, id = 0, *a)
    ret = easyanna_pbLoadTrainer(type, name, id, *a)
    begin
      if EasyAnna.on?(type, id) && ret && ret[2]
        ret[2].each { |p| next if !p; p.level = 85; p.calcStats; p.hp = p.totalhp }
      end
    rescue
    end
    ret
  end
end

if !Object.private_method_defined?(:easyanna_pbTrainerBattle) && Object.private_method_defined?(:pbTrainerBattle)
  Object.send(:alias_method, :easyanna_pbTrainerBattle, :pbTrainerBattle)
  def pbTrainerBattle(trainerid, trainername, endspeech = nil, doublebattle = false, trainerparty = 0, *a, **kw)
    if EasyAnna.on?(trainerid, trainerparty)
      ($game_variables[:Forced_Field_Effect] = :INDOOR) rescue nil
    end
    easyanna_pbTrainerBattle(trainerid, trainername, endspeech, doublebattle, trainerparty, *a, **kw)
  end
end
