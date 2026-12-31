-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28388296, "Scrap Factory", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "All \"Scrap\" monsters gain 200 ATK and DEF. When a face-up \"Scrap\" monster(s) on the field is destroyed by a card effect and sent to the Graveyard (except during the Damage Step): You can Special Summon 1 \"Scrap\" monster from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "scrap" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
