package func.awake.newItem
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.awake.AwakeData;
   import func.awake.item.AwakeContent;
   import func.awake.item.IAwakeContent;
   import net.protocol.fool.FoolSend;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import utils.CommonUtils;
   
   public class AwakeContent7 extends AwakeContent implements IAwakeContent
   {
      
      private var m_arrRewardId:Array = [30174,10204];
      
      private var m_btnGetReward:F_button;
      
      private var m_mcHasGet:MovieClip;
      
      public function AwakeContent7(param1:MovieClip)
      {
         super(param1);
      }
      
      override protected function initView() : void
      {
         var _loc1_:int = 0;
         m_btnGetReward = new F_button(m_mcView["fla_btnGetReward"]);
         m_btnGetReward.addEventListener("click",onGetReward);
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            showReward(m_mcView["fla_mcShowGrid" + _loc1_],_loc1_);
            _loc1_++;
         }
         m_mcHasGet = m_mcView["fla_mcGetItem"];
         m_mcHasGet.visible = false;
      }
      
      private function showReward(param1:MovieClip, param2:int) : void
      {
         var _loc4_:F_absGrid = null;
         var _loc3_:PropBaseData = null;
         _loc4_ = new F_absGrid(param2,param1);
         trace(m_arrRewardId[param2]);
         _loc3_ = GameData.g_propList.getProp(m_arrRewardId[param2]);
         _loc4_.addOrUpdateIcon(_loc3_);
      }
      
      override public function updateView() : void
      {
         if(AwakeData.instance.iThreeRewardState == 0)
         {
            m_btnGetReward.visible = true;
            m_mcHasGet.visible = false;
         }
         else
         {
            m_btnGetReward.visible = false;
            m_mcHasGet.visible = true;
         }
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         if(!CommonUtils.checkBagEnoughWithNum(0,1))
         {
            PromptControl.getInstance().autoDestroyText("背包的格子不够，整理下再来哦");
            return;
         }
         FoolSend.requestThreeReward();
      }
   }
}

