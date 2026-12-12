package ui.practiceTower
{
   import cfg.Global;
   import control.data.DataBackpackControl;
   import control.practiceTower.PracticeTowerControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.game.Send;
   import ui.backpack.BackpackControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class MopUpItem
   {
      
      private static var SWEEP_ITEM:int = 22403;
      
      private var m_content:MovieClip;
      
      private var m_btnClose:SimpleButton;
      
      private var m_mcNormal:MovieClip;
      
      private var m_mcSelect:MovieClip;
      
      private var m_btnMopUp:SimpleButton;
      
      private var m_btnNormal:SimpleButton;
      
      private var m_btnHigh:SimpleButton;
      
      private var m_txtNeed:F_label;
      
      private var m_txtNormal:F_label;
      
      private var m_txtHigh:F_label;
      
      private var m_grid:F_absGrid;
      
      private var m_mapId:int;
      
      private var m_type:int;
      
      private var m_need:int;
      
      private var m_pd:PropBaseData;
      
      private var m_own:int;
      
      private var m_highNeed:int;
      
      private var m_normalNeed:int;
      
      public function MopUpItem(param1:MovieClip)
      {
         super();
         this.m_content = param1;
         m_btnClose = this.m_content["fla_btnClose"] as SimpleButton;
         this.m_mcNormal = this.m_content["fla_mcNormal"];
         this.m_mcSelect = this.m_content["fla_mcItem2"];
         m_btnMopUp = this.m_mcNormal["fla_btnMopUp"] as SimpleButton;
         m_btnNormal = this.m_mcSelect["fla_btnNormal"] as SimpleButton;
         m_btnHigh = this.m_mcSelect["fla_btnHigh"] as SimpleButton;
         this.m_txtNeed = new F_label(this.m_mcNormal["fla_txtNeed"]);
         this.m_txtNormal = new F_label(this.m_mcSelect["fla_txtNormal"]);
         this.m_txtHigh = new F_label(this.m_mcSelect["fla_txtHigh"]);
         m_pd = GameData.g_propList.getProp(SWEEP_ITEM);
         this.m_grid = new F_absGrid(1,this.m_content["fla_mcItem"]);
         this.m_btnClose.addEventListener("click",closeClick);
         this.m_btnMopUp.addEventListener("click",mopUpClick);
         this.m_btnNormal.addEventListener("click",normalClick);
         this.m_btnHigh.addEventListener("click",highClick);
         Global.g_LocalEvents.addEventListener("updatePackNum",onItemUpdate);
      }
      
      public function setData(param1:int, param2:int) : void
      {
         this.m_mcNormal.visible = param1 == 0;
         this.m_mcSelect.visible = param1 == 1;
         this.m_mapId = param2;
         this.m_type = param1;
         onItemUpdate(null);
      }
      
      public function onItemUpdate(param1:LocalEvent) : void
      {
         m_own = DataBackpackControl.getInstance().getCountBySubType(SWEEP_ITEM);
         switch(this.m_type)
         {
            case 0:
               this.m_need = this.getNeedCost(this.m_mapId);
               if(m_own < m_need)
               {
                  this.m_txtNeed.htmlText = "本次需要消耗：<font color=\'#ff0000\'>" + this.m_pd.name + "x" + m_need + "</font>";
               }
               else
               {
                  this.m_txtNeed.htmlText = "本次需要消耗：<font color=\'#00cc00\'>" + this.m_pd.name + "x" + m_need + "</font>";
               }
               break;
            case 1:
               this.m_highNeed = this.getNeedCost(910001);
               this.m_normalNeed = this.getNeedCost(900001);
               if(m_own < m_highNeed)
               {
                  this.m_txtHigh.htmlText = "精英模式：<font color=\'#ff0000\'>" + this.m_pd.name + "x" + m_highNeed + "</font>";
               }
               else
               {
                  this.m_txtHigh.htmlText = "精英模式：<font color=\'#00cc00\'>" + this.m_pd.name + "x" + m_highNeed + "</font>";
               }
               if(m_own < m_normalNeed)
               {
                  this.m_txtNormal.htmlText = "普通模式：<font color=\'#ff0000\'>" + this.m_pd.name + "x" + m_normalNeed + "</font>";
                  break;
               }
               this.m_txtNormal.htmlText = "普通模式：<font color=\'#00cc00\'>" + this.m_pd.name + "x" + m_normalNeed + "</font>";
         }
         this.m_pd.curHeapNum = this.m_own;
         this.m_grid.addOrUpdateIcon(this.m_pd);
         if(this.m_own > 0)
         {
            this.m_grid.content.filters = null;
         }
         else
         {
            this.m_grid.content.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      private function getNeedCost(param1:int) : int
      {
         var _loc4_:int = 0;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propSweep");
         m_waterCFGList = [];
         for each(var _loc3_:Object in _loc2_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               if(param1 == int(_loc3_["PassId"]))
               {
                  return int(_loc3_["CostNum"]);
               }
            }
         }
         return _loc4_;
      }
      
      private function closeClick(param1:MouseEvent) : void
      {
         this.visible = false;
      }
      
      private function mopUpClick(param1:MouseEvent) : void
      {
         if(this.m_own < this.m_need)
         {
            BackpackControl.getInstance().showAlert(SWEEP_ITEM);
            return;
         }
         Send.sendPassSweep(this.m_mapId);
      }
      
      private function normalClick(param1:MouseEvent) : void
      {
         if(!PracticeTowerControl.getInstance().checkLvEnable(900001))
         {
            return;
         }
         if(this.m_own < this.m_normalNeed)
         {
            BackpackControl.getInstance().showAlert(SWEEP_ITEM);
            return;
         }
         Send.sendPassSweep(900001);
      }
      
      private function highClick(param1:MouseEvent) : void
      {
         if(!PracticeTowerControl.getInstance().checkLvEnable(910001))
         {
            return;
         }
         if(this.m_own < this.m_highNeed)
         {
            BackpackControl.getInstance().showAlert(SWEEP_ITEM);
            return;
         }
         Send.sendPassSweep(910001);
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

