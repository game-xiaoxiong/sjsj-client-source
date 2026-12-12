package newFunc.goldWeaponRise
{
   import cfg.Global;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.LinkUtils;
   import utils.StringUtil;
   
   public class GoldWeaponRiseTaskItem
   {
      
      public static const REWARD_NUM:int = 1;
      
      private var m_content:MovieClip;
      
      private var m_textDesc:F_label;
      
      private var m_btnGet:F_button;
      
      private var m_btnGo:F_button;
      
      private var m_taskId:int;
      
      private var m_xml:Object;
      
      private var m_mcGeted:MovieClip;
      
      private var m_textNum:F_label;
      
      private var gridList:Array;
      
      public function GoldWeaponRiseTaskItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_textDesc = new F_label(m_content["fla_textDesc"]);
         m_btnGet = new F_button(m_content["fla_btnGet"]);
         m_btnGet.addEventListener("click",onGetClickHandler);
         m_btnGo = new F_button(m_content["fla_btnGo"]);
         m_btnGo.addEventListener("click",onGoClickHandlerNew);
         m_mcGeted = m_content["fla_mcGeted"];
         m_textNum = new F_label(m_content["fla_textNum"]);
         gridList = [];
         _loc1_ = 0;
         while(_loc1_ < 1)
         {
            gridList.push(new F_absGrid(0,m_content["fla_grid" + _loc1_]));
            _loc1_++;
         }
      }
      
      public function update(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:Array = null;
         var _loc6_:PropBaseData = null;
         m_taskId = 0;
         this.m_content.visible = param1 != null;
         if(param1)
         {
            m_xml = GoldWeaponRiseControl.getInstance().getTaskCFG(param1[0]);
            if(m_xml)
            {
               m_taskId = int(m_xml["SN"]);
               _loc3_ = int(m_xml["Progress"]);
               m_textDesc.text = m_xml["Desc"];
               m_btnGet.visible = param1[2] == 0 && param1[1] >= _loc3_;
               m_btnGo.visible = param1[2] == 0 && param1[1] < _loc3_;
               m_btnGo.button.filters = null;
               if(int(m_xml["goType"]) == 0)
               {
                  m_btnGo.visible = false;
               }
               _loc2_ = StringUtil.extractStringToArray(m_xml["RewardList"],";");
               if(param1[2] == 0 && param1[1] >= _loc3_)
               {
                  m_btnGet.button.filters = null;
               }
               else
               {
                  m_btnGet.button.filters = ColorTool.FILTER_GREY_COLOR;
               }
               m_mcGeted.visible = param1[2] == 1;
               if(param1[1] >= _loc3_)
               {
                  m_textNum.htmlText = "<font color=\'#00FF00\'>(" + param1[1] + "/" + _loc3_ + ")</font>";
               }
               else
               {
                  m_textNum.text = "(" + param1[1] + "/" + _loc3_ + ")";
               }
               _loc5_ = 0;
               while(_loc5_ < 1)
               {
                  if(_loc2_[_loc5_])
                  {
                     _loc4_ = StringUtil.extractStringToIntArray(_loc2_[_loc5_]);
                     _loc6_ = GameData.g_propList.getProp(_loc4_[0]);
                     if(_loc6_)
                     {
                        _loc6_.curHeapNum = _loc4_[1];
                     }
                     gridList[_loc5_].addOrUpdateIcon(_loc6_);
                     gridList[_loc5_].visible = true;
                  }
                  else
                  {
                     gridList[_loc5_].visible = false;
                  }
                  _loc5_++;
               }
            }
         }
      }
      
      private function onGetClickHandler(param1:MouseEvent) : void
      {
         GoldWeaponRiseSend.requestTaskReward(m_taskId);
      }
      
      private function onGoClickHandlerNew(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:PropBaseData = null;
         if(m_taskId == 1 || m_taskId == 2 || m_taskId == 3 || m_taskId == 4 || m_taskId == 5)
         {
            if(!AdventureModel.getInstance().checkAdventureOpenStatus(160841))
            {
               PromptControl.getInstance().autoDestroyText("通关远航剧情副本“大漠孤烟”-“神兵之谜”后才能进入");
               return;
            }
         }
         if(m_taskId == 4 || m_taskId == 5)
         {
            _loc2_ = 10152;
            if(GameData.me.soulID != _loc2_)
            {
               _loc3_ = GameData.g_propList.getProp(_loc2_);
               if(_loc3_)
               {
                  PromptControl.getInstance().autoDestroyText("需要出战" + _loc3_.name + "才能挑战该神兵副本");
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("当前出战武魂不能挑战该神兵副本");
               }
               return;
            }
         }
         if(!int(m_xml["isClosePanel"]))
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("GOLDWEAPON_CLOSE_PANEL"));
         }
         LinkUtils.gotoTask(int(m_xml["goType"]),int(m_xml["GoParam"]));
         GoldWeaponRiseControl.getInstance().closePanel();
      }
   }
}

