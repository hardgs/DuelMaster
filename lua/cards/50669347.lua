-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50669347, "Nephthys, the Sacred Preserver", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase, if this card was Link Summoned: You can activate 1 of these effects; \u{25cf} Add 1 Level 8 Winged Beast monster from your Deck to your hand, then you can add 1 Ritual Spell from your GY to your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Destroy 1 \"Nephthys\" monster this card points to, and Special Summon 1 \"Nephthys" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "nephthys" }, kind = "monster" }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "nephthys" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
