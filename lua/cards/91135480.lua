-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91135480, "Time Thief Double Barrel", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a card or effect: You can detach up to 3 different types of materials from this card (Monster, Spell, and Trap), then apply the following effect(s) depending on what was detached, in sequence.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Monster: This card gains 400 ATK.", "Spell: Take control of 1 face-up monster your opponent controls until the End Ph", "Trap: Negate the effects of 1 Effect Monster on the field until the end of this " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 400, dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "control", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, who = "me" })
      end
      if opt == 3 then
        kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", isEffect = true }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "end_turn" })
      end
    end,
  }
end)
