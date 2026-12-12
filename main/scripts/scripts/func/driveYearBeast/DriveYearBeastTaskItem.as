package func.driveYearBeast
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
   
   public class DriveYearBeastTaskItem
   {
      
      private var m_content:MovieClip;
      
      private var m_textDesc:F_label;
      
      private var m_grid:F_absGrid;
      
      private var m_btnGet:F_button;
      
      private var m_btnGo:F_button;
      
      private var m_mcHad:MovieClip;
      
      private var m_taskId:int;
      
      private var m_xml:Object;
      
      public function DriveYearBeastTaskItem(param1:MovieClip)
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
         m_mcHad = m_content["fla_mcHad"];
         m_mcHad.visible = false;
         m_btnGo.addEventListener("click",onGoClickHandler);
         m_btnGet.addEventListener("click",onGetClickHandler);
      }
      
      public function update(param1:Array, param2:Object) : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc6_:Array = null;
         var _loc7_:PropBaseData = null;
         this.m_content.visible = param1 != null;
         if(param1)
         {
            if(param2)
            {
               m_xml = param2;
               m_taskId = int(param2["SN"]);
               _loc5_ = int(param2["Progress"]);
               _loc3_ = int(param2["Quality"]);
               switch(_loc3_ - 1)
               {
                  case 0:
                     m_textDesc.htmlText = "<font color=\'#339933\'>" + param2["Desc"] + "(" + param1[1] + "/" + _loc5_ + ")" + "</font>";
                     break;
                  case 1:
                     m_textDesc.htmlText = "<font color=\'#1FA6F8\'>" + param2["Desc"] + "(" + param1[1] + "/" + _loc5_ + ")" + "</font>";
                     break;
                  case 2:
                     m_textDesc.htmlText = "<font color=\'#B581FD\'>" + param2["Desc"] + "(" + param1[1] + "/" + _loc5_ + ")" + "</font>";
                     break;
                  case 3:
                     m_textDesc.htmlText = "<font color=\'#FF8F20\'>" + param2["Desc"] + "(" + param1[1] + "/" + _loc5_ + ")" + "</font>";
               }
               if(param1[2] == 1)
               {
                  m_btnGet.visible = false;
                  m_btnGo.visible = false;
                  m_mcHad.visible = true;
               }
               else
               {
                  m_mcHad.visible = false;
                  m_btnGet.visible = param1[2] == 0 && param1[1] >= _loc5_;
                  m_btnGo.visible = param1[2] == 0 && param1[1] < _loc5_;
               }
               _loc4_ = StringUtil.extractStringToArray(param2["RewardList"],";");
               _loc6_ = StringUtil.extractStringToIntArray(_loc4_[0]);
               _loc7_ = GameData.g_propList.getProp(_loc6_[0]);
               if(_loc7_)
               {
                  _loc7_.curHeapNum = _loc6_[1];
               }
               m_grid.addOrUpdateIcon(_loc7_);
            }
         }
      }
      
      private function onGetClickHandler(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new GameEvent("ADD_TASK",m_taskId));
      }
      
      private function onGoClickHandler(param1:MouseEvent) : void
      {
         if(m_taskId == 44)
         {
            DriveYearBeastControl.getInstance().closePanel();
         }
         else
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("CLOSE_PANEL"));
         }
         LinkUtils.gotoTask(int(m_xml["goType"]),int(m_xml["GoParam"]));
      }
   }
}

