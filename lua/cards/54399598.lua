-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54399598, "Fleeting Flower of the Magician", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 face-up Spell/Trap your opponent controls, or 1 Spell/Trap you control; destroy it, then if you targeted a card you control, you can apply 1 of these effects.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { kind = "spelltrap", faceUp = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Place 1 monster from your GY in your Spell & Trap Zone as a face-up Continuous S", "Add 1 Equip or Continuous Spell from your GY to your hand." }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { kind = "spell", isContinuous = true }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
