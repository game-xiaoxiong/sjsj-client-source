package newFunc.autumnHarvestFruit
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.LinkUtils;
   import utils.StringUtil;
   
   public class taskItem
   {
      
      private var m_content:MovieClip;
      
      private var m_textDesc:F_label;
      
      private var m_grid:F_absGrid;
      
      private var m_btnGet:F_button;
      
      private var m_btnGo:F_button;
      
      private var m_mcHad:F_button;
      
      private var m_taskId:int;
      
      private var m_xml:Object;
      
      public function taskItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_textDesc = new F_label(m_content["fla_textDesc"]);
         m_textDesc.bold = true;
         m_grid = new F_absGrid(0,m_content["fla_grid"]);
         m_btnGet = new F_button(m_content["fla_btnGet"]);
         m_btnGo = new F_button(m_content["fla_btnGo"]);
         m_mcHad = new F_button(m_content["fla_btnHad"]);
         m_mcHad.enabled = false;
         m_mcHad.visible = false;
         m_btnGo.addEventListener("click",onGoClickHandler);
         m_btnGet.addEventListener("click",onGetClickHandler);
      }
      
      public function update(param1:Array, param2:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Array = null;
         var _loc5_:Array = null;
         var _loc6_:PropBaseData = null;
         this.m_content.visible = param1 != null;
         if(param1 && param2)
         {
            m_xml = param2;
            m_taskId = int(param2["SN"]);
            _loc4_ = int(param2["Progress"]);
            m_textDesc.htmlText = param2["Desc"] + "(" + param1[1] + "/" + _loc4_ + ")";
            if(param1[2] == 1)
            {
               m_btnGet.visible = false;
               m_btnGo.visible = false;
               m_mcHad.visible = true;
            }
            else
            {
               m_mcHad.visible = false;
               m_btnGet.visible = param1[2] == 0 && param1[1] >= _loc4_;
               m_btnGo.visible = param1[2] == 0 && param1[1] < _loc4_;
            }
            _loc3_ = StringUtil.extractStringToArray(param2["RewardList"],";");
            _loc5_ = StringUtil.extractStringToIntArray(_loc3_[0]);
            _loc6_ = GameData.g_propList.getProp(_loc5_[0]);
            if(_loc6_)
            {
               _loc6_.curHeapNum = _loc5_[1];
            }
            m_grid.addOrUpdateIcon(_loc6_);
         }
      }
      
      private function onGetClickHandler(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new GameEvent("NEW_TASK",m_taskId));
      }
      
      private function onGoClickHandler(param1:MouseEvent) : void
      {
         if(!int(m_xml["isClosePanel"]))
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("NEW_CLOSE_PANEL"));
         }
         LinkUtils.gotoTask(int(m_xml["goType"]),int(m_xml["GoParam"]));
      }
   }
}

