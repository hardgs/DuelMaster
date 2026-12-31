// GENERATED from 2372506.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(2372506, (c) => {
  c.quick({
    range: ["hand", "set"],
    speed: 3,
    description: "When your opponent activates a monster effect, or a Normal Spell/Trap Card: Choose 3 Spells/Traps with different names from your Deck and 1 monster in your Main Monster Zone that mentions \"Light and Darkness Ritual\". Special Summon the Spells/Traps as Normal Monsters (Spellcaster/DARK/Level 8/ATK 0/",
    condition: (g) => {
      return ((((g.chainLink != null) && (g.chainLink.player !== g.player)) && (g.chainLink.card != null)) && g.chainLink.card.isMonster());
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["chaos magical hats"],
            race: "Spellcaster",
            attribute: "DARK",
            kind: "spelltrap",
            level: 8,
            faceUp: false,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
            faceUp: false,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Chaos Magical Hats" });
