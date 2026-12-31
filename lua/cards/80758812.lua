-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80758812, "Gemini Ablation", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase: You can discard 1 card, then activate 1 of these effects; \u{25cf} Special Summon 1 Gemini monster from your Deck as an Effect Monster that gains its effects.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Tribute 1 Gemini monster, and if you do, Special Summon 1 FIRE Warrior monster f" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { race = "Warrior", attribute = "FIRE", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
