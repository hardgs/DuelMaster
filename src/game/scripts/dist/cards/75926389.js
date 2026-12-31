// GENERATED from 75926389.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(75926389, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When your opponent activates a card or effect: Draw cards equal to the number of Level 8 or higher LIGHT Machine Fusion Monsters you control.",
    condition: (g) => {
      return ((g.chainLink != null) && (g.chainLink.player !== g.player));
    },
    operation: (g) => {
    },
  });
  c.trigger({
    range: ["spell", "field"],
    speed: 2,
    event: "phase_start",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During your Standby Phase: You can banish this card from your GY; shuffle up to 6 of your banished LIGHT Machine monsters into the Deck, including a Union monster.",
    condition: (g) => {
      return ((g.phase === "standby") && g.isMyTurn);
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "me",
          where: "banished",
          filter: {
            race: "Machine",
            attribute: "LIGHT",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 6,
          },
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "A-to-Z Energy Load" });
