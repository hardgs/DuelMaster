-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32448765, "Trickstar Holly Angel", function(c)
  c:ignition{
    range = { "monster" },
    description = "Each time a \"Trickstar\" monster(s) is Normal or Special Summoned to a zone(s) this card points to, inflict 200 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 200, who = "opponent" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "\"Trickstar\" monsters this card points to cannot be destroyed by battle or card effects.",
    props = { "indestructible_battle", "indestructible_effect" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster" }, t, g) end,
  }
end)
