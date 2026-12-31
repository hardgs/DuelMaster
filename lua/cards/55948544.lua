-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55948544, "Judgment of the Pharaoh", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Pay half of your Life Points. Select and activate an appropriate effect which can be applied: \u{25cf} If \"Yu-Jo Friendship\" is in your Graveyard, until the end of this turn: your opponent cannot Normal Summon, Set, Flip Summon, or Special Summon a monster(s) or activate an Effect Monster's effect.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "If \"Unity\" is in your Graveyard, until the end of this turn: negate the effects " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "spelltrap", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
      end
    end,
  }
end)
