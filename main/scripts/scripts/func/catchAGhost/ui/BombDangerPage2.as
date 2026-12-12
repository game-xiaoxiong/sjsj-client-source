package func.catchAGhost.ui
{
   import control.prompt.PromptWindowControl;
   import cookie.CacheData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.catchAGhost.CatchAGhostControl;
   import func.catchAGhost.data.CatchAGhostData;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryModule;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   
   public class BombDangerPage2
   {
      
      private var m_content:MovieClip;
      
      private var m_txtHavekey:F_label;
      
      private var m_mcActivity:MovieClip;
      
      private var m_btnUnlock:F_button;
      
      private var m_btnGetkey:F_button;
      
      private var m_gridKey:F_absGrid;
      
      private var m_keyNum:int;
      
      public function BombDangerPage2(param1:MovieClip)
      {
         super();
         m_content = param1;
         init();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function init() : void
      {
         m_txtHavekey = new F_label(m_content["fla_txtHavekey"]);
         m_btnUnlock = new F_button(m_content["fla_btnUnlock"] as SimpleButton);
         m_btnUnlock.addEventListener("click",onItemClick1);
         m_btnGetkey = new F_button(m_content["fla_btnGetkey"] as SimpleButton);
         m_btnGetkey.addEventListener("click",onItemClick2);
         m_gridKey = new F_absGrid(0,m_content["fla_gridKey"]);
         m_gridKey.addOrUpdateIconByPropId(30214);
         m_mcActivity = m_content["fla_mcBomb"];
      }
      
      public function update() : void
      {
         if(CacheData.getInstance().getCache("NEWSTORY_SIMAZHAO_SecondPage") != 2)
         {
            NewStoryModule.getInstance().startStory(300731);
            CacheData.getInstance().setCache("NEWSTORY_SIMAZHAO_SecondPage",2);
         }
         var _loc2_:int = CatchAGhostControl.getInstance().m_resolveBomb2;
         if(_loc2_)
         {
            m_mcActivity.gotoAndStop(2);
         }
         else
         {
            m_mcActivity.gotoAndStop(1);
         }
         var _loc1_:CatchAGhostData = CatchAGhostControl.getInstance().funcData;
         m_keyNum = _loc1_.getAvatarNum(30214);
         m_txtHavekey.text = m_keyNum.toString() + "/1";
      }
      
      private function onItemClick1(param1:MouseEvent) : void
      {
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var ev:MouseEvent = param1;
         var confirmRequestExchange:* = function():void
         {
            if(!CommonUtils.checkBagEnoughWithNum(1,0))
            {
               PromptControl.getInstance().autoDestroyText("背包格子不够，整理背包再来哦");
               return;
            }
            CatchAGhostControl.getInstance().requestRemoveBomb(2);
         };
         var _keyNum:int = m_keyNum;
         if(_keyNum)
         {
            _str = "是否使用1把钥匙解开炸弹？";
            _prompt = new PromptMsgCanCallBack(_str,"系统提示",4,confirmRequestExchange);
            PromptWindowControl.getInstance().prompt(_prompt);
            this.update();
            return;
         }
         PromptControl.getInstance().autoDestroyText("钥匙数量不足,请先获取");
      }
      
      private function onItemClick2(param1:MouseEvent) : void
      {
         CatchAGhostControl.getInstance().openPanel();
      }
      
      public function updateStoryEnd() : void
      {
         if(CacheData.getInstance().getCache("NEWSTORY_SIMAZHAO_SecondPageEND") != 2)
         {
            NewStoryModule.getInstance().startStory(300741);
            CacheData.getInstance().setCache("NEWSTORY_SIMAZHAO_SecondPageEND",2);
         }
      }
   }
}

