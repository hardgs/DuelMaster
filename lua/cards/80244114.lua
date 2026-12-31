-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80244114, "Stardust Phantom", function(c)
  c:ignition{
    range = { "grave" },
    description = "When this card you control is destroyed by your opponent's card (either by battle or by card effect) and sent to your Graveyard, you can select 1 \"Stardust Dragon\" in your Graveyard and Special Summon it in face-up Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Once per turn, that Synchro Monster cannot be destroyed by battle, but each time this effect is applied, it loses 800 ATK and DEF at the end of the Damage Step.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster", isSynchro = true }, t, g) end,
  }
end)
