package func.magicWeekActivity
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   
   public class MagicWeekActivityItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_btnReward:F_button;
      
      private var m_btnReward1:F_button;
      
      private var m_mcGot:MovieClip;
      
      private var m_mcReplace:MovieClip;
      
      private var m_gridArr:Array;
      
      public function MagicWeekActivityItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         init();
      }
      
      private function init() : void
      {
         var _loc1_:int = 0;
         m_mcGot = m_content["fla_btnGot"];
         m_btnReward = new F_button(m_content["fla_btnGet"]);
         m_btnReward.addEventListener("click",OnReward);
         m_mcReplace = m_content["fla_btnReplaceGot"];
         m_mcReplace.visible = false;
         m_btnReward1 = new F_button(m_content["fla_btnReplace"]);
         m_btnReward1.addEventListener("click",OnReward1);
         m_gridArr = [];
         _loc1_ = 1;
         while(_loc1_ < 2)
         {
            m_gridArr.push(new F_absGrid(_loc1_,m_content["fla_mcGrid" + _loc1_] as MovieClip));
            _loc1_++;
         }
      }
      
      private function OnReward(param1:MouseEvent) : void
      {
         MagicWeekActivitySend.requestReward(m_index + 1);
      }
      
      private function OnReward1(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         if(MagicWeekActivityControl.getInstance().freeCnt < MagicWeekActivityControl.getInstance().freeSignCount)
         {
            _loc3_ = "您确定使用0个元宝补签吗？";
         }
         else
         {
            _loc3_ = "您确定使用" + MagicWeekActivityControl.getInstance().signCost + "个元宝补签吗？";
         }
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"系统提示",4,onOK);
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function onOK() : void
      {
         m_mcReplace.visible = true;
         MagicWeekActivitySend.requestRetro(m_index + 1);
      }
      
      public function setdate(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc5_:F_absGrid = null;
         var _loc3_:Array = null;
         var _loc4_:PropBaseData = null;
         _loc2_ = 0;
         while(_loc2_ < 1)
         {
            _loc5_ = m_gridArr[_loc2_];
            _loc3_ = param1[_loc2_];
            if(_loc3_)
            {
               _loc5_.visible = true;
               _loc4_ = GameData.g_propList.getProp(_loc3_[0]);
               _loc4_.curHeapNum = _loc3_[1];
               _loc5_.addOrUpdateIcon(_loc4_);
               if(param1.length == 1)
               {
               }
            }
            else
            {
               _loc5_.visible = false;
            }
            _loc2_++;
         }
      }
      
      public function update(param1:int) : void
      {
         switch(param1)
         {
            case 0:
               m_mcGot.visible = false;
               m_btnReward.enabled = false;
               m_btnReward1.visible = false;
               break;
            case 1:
               m_mcGot.visible = false;
               m_btnReward.enabled = true;
               m_btnReward1.visible = false;
               break;
            case 2:
               m_mcGot.visible = true;
               m_btnReward.visible = false;
               m_btnReward1.visible = false;
               break;
            case 3:
               m_mcGot.visible = false;
               m_btnReward.visible = false;
               m_btnReward1.visible = true;
         }
      }
   }
}

