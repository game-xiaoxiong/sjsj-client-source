package func.StarImage
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import net.protocol.starImage.Send;
   import newFunc.lvBuActivity.LvBuActivityControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.LinkUtils;
   import utils.StringUtil;
   
   public class StarImageTaskItem
   {
      
      private var m_id:int;
      
      private var m_content:MovieClip;
      
      private var m_grid:F_absGrid;
      
      private var m_mcGot:MovieClip;
      
      private var m_txtDesc:F_label;
      
      private var m_txtProgress:F_label;
      
      private var m_btnGo:F_button;
      
      private var m_btnGet:F_button;
      
      private var m_status:int;
      
      private var m_taskId:int;
      
      private var m_data:Array;
      
      private var m_xml:Object;
      
      public function StarImageTaskItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_txtDesc = new F_label(m_content["fla_txtDesc"]);
         m_txtProgress = new F_label(m_content["fla_textProgress"]);
         m_mcGot = m_content["fla_mcGot"];
         m_grid = new F_absGrid(0,m_content["fla_mcReward"]);
         m_mcGot.visible = false;
         m_btnGo = new F_button(m_content["fla_btnGo"]);
         m_btnGet = new F_button(m_content["fla_btnGet"]);
         m_btnGet.visible = false;
         m_btnGo.addEventListener("click",onGoClickHandler);
         m_btnGet.addEventListener("click",onGetClickHandler);
      }
      
      public function update(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:PropBaseData = null;
         m_data = param1;
         m_taskId = 0;
         this.m_content.visible = param1 != null;
         if(m_data)
         {
            m_xml = StarImageControl.getInstance().getTaskCFG(param1[0]);
            if(m_xml)
            {
               m_taskId = int(m_xml["SN"]);
               m_txtDesc.text = m_xml["Desc"];
               m_mcGot.visible = param1[2] == 1;
               _loc3_ = int(m_xml["Progress"]);
               m_txtProgress.text = param1[1] + "/" + _loc3_;
               m_btnGet.visible = param1[2] == 0 && param1[1] >= _loc3_;
               m_btnGo.visible = param1[2] == 0 && param1[1] < _loc3_;
               m_btnGo.button.filters = null;
               if(int(m_xml["goType"]) == 0)
               {
                  m_btnGo.button.filters = ColorTool.FILTER_GREY_COLOR;
               }
               _loc2_ = StringUtil.extractStringToArray(m_xml["RewardList"],";");
               _loc4_ = StringUtil.extractStringToIntArray(_loc2_[0]);
               _loc5_ = GameData.g_propList.getProp(_loc4_[0]);
               if(_loc5_)
               {
                  _loc5_.curHeapNum = _loc4_[1];
               }
               m_grid.addOrUpdateIcon(_loc5_);
            }
         }
      }
      
      private function onGetClickHandler(param1:MouseEvent) : void
      {
         Send.sendGetTaskReward(m_taskId);
      }
      
      private function onGoClickHandler(param1:MouseEvent) : void
      {
         LinkUtils.gotoTask(int(m_xml["goType"]),int(m_xml["GoParam"]));
         StarImageControl.getInstance().closePanel();
         LvBuActivityControl.getInstance().closeTaskPanel();
         LvBuActivityControl.getInstance().close();
      }
   }
}

