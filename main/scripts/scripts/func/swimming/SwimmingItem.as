package func.swimming
{
   import data.GameData;
   import data.newTask.NewSubTaskData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.mission.DataSubMissionControl;
   import func.mission.MissionModule;
   import net.protocol.swimming.SwimmingSend;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class SwimmingItem
   {
      
      private var m_mcView:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_txtTask:F_label;
      
      private var m_btnGet:F_button;
      
      private var m_btnGo:F_button;
      
      private var m_mcGrid:F_absGrid;
      
      private var m_mcGet:MovieClip;
      
      private var m_iIndex:int;
      
      private var m_task:NewSubTaskData;
      
      public function SwimmingItem(param1:MovieClip, param2:int)
      {
         super();
         m_mcView = param1;
         m_iIndex = param2;
         initItem();
      }
      
      private function initItem() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:String = null;
         var _loc7_:F_absGrid = null;
         var _loc4_:PropBaseData = null;
         m_txtName = new F_label(m_mcView["fla_txtClothesName"]);
         m_txtName.text = "";
         m_txtTask = new F_label(m_mcView["fla_txtTask"]);
         m_txtTask.text = "";
         m_btnGet = new F_button(m_mcView["fla_btnGetReward"]);
         m_btnGet.addEventListener("click",onGetReward);
         m_btnGo = new F_button(m_mcView["fla_btnGo"]);
         m_btnGo.addEventListener("click",onGoTo);
         m_mcGet = m_mcView["fla_mcGeted"];
         var _loc5_:int = int(SwimmingController.instance.getXMLStrByIndex(m_iIndex,"CondId"));
         if(_loc5_ == 0)
         {
            m_mcView.visible = false;
            return;
         }
         m_task = DataSubMissionControl.getInstance().getSubTask(_loc5_);
         if(GameData.me.sex == 0)
         {
            _loc6_ = SwimmingController.instance.getXMLStrByIndex(m_iIndex,"FemaleRewardList");
         }
         else
         {
            _loc6_ = SwimmingController.instance.getXMLStrByIndex(m_iIndex,"MaleRewardList");
         }
         var _loc1_:Array = _loc6_.split(/,/);
         _loc2_ = int(_loc1_[0]);
         _loc3_ = int(_loc1_[1]);
         _loc7_ = new F_absGrid(0,m_mcView["fla_mcClothesItem"]);
         _loc4_ = GameData.g_propList.getProp(_loc2_);
         _loc4_.curHeapNum = _loc3_;
         _loc7_.addOrUpdateIcon(_loc4_);
         m_txtName.text = _loc4_.name;
         updateData();
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         if(m_task == null)
         {
            return;
         }
         SwimmingSend.requestReweard(m_task.id);
      }
      
      private function onGoTo(param1:MouseEvent) : void
      {
         if(m_task == null)
         {
            return;
         }
         if(MissionModule.getInstance().missionJumpModule(m_task))
         {
            SwimmingController.instance.onClosePanel();
         }
      }
      
      public function updateData() : void
      {
         if(m_mcView == null)
         {
            return;
         }
         if(m_task == null)
         {
            return;
         }
         var _loc1_:int = SwimmingController.instance.taskState(m_task.id);
         m_btnGet.visible = false;
         m_btnGo.visible = false;
         m_mcGet.visible = false;
         switch(_loc1_)
         {
            case 0:
               if(m_task.type != 0)
               {
                  m_btnGo.visible = true;
               }
               break;
            case 1:
               m_btnGet.visible = true;
               break;
            case 2:
               m_mcGet.visible = true;
         }
         if(_loc1_ == 0)
         {
            m_txtTask.text = m_task.describe + " " + SwimmingController.instance.taskProgress(m_task.id) + "/" + m_task.totalProgress;
         }
         else
         {
            m_txtTask.text = m_task.describe;
         }
      }
   }
}

