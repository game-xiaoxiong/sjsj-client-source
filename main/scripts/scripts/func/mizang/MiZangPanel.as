package func.mizang
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.tip.F_itemTip;
   import utils.CommonUtils;
   
   public class MiZangPanel extends CommonWindow
   {
      
      private var m_tip:F_itemTip;
      
      private var m_txtTime:TextField;
      
      private var m_btnClick:SimpleButton;
      
      private var m_typeVec:Vector.<MiZangTypeItem>;
      
      private var m_rewardVec1:Vector.<MiZangRewradItem>;
      
      private var m_rewardVec2:Vector.<MiZangRewradItem>;
      
      private var m_rewardVec3:Vector.<MiZangRewradItem>;
      
      public function MiZangPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_tip = new F_itemTip(m_mainView["fla_btnTips"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>灵炼秘藏活动规则：</font>\n<font color=\'#00FF00\'>1.</font>每日上线即可领取当日登录奖励；\n<font color=\'#00FF00\'>2.</font>解锁【璇玑宝库】【乾坤秘藏】礼包，可再对应获得一份超值额外奖励；\n<font color=\'#00FF00\'>3.</font>【璇玑宝库】【乾坤秘藏】礼包的奖励全部领取完后，可重置开通礼包后继续领取对应礼包奖励；\n<font color=\'#00FF00\'>4.</font>若购买礼包时活动剩余时间不足7天，领取期将自动延长10天，还请记得及时领取奖励噢~\n<font color=\'#00FF00\'>5.</font>3月19日后将无法开通和重置【璇玑宝库】、【乾坤秘藏】礼包。";
         m_txtTime = m_mainView["fla_txtTime"];
         m_txtTime.text = "";
         m_btnClick = m_mainView["fla_btnClick"];
         m_btnClick.addEventListener("click",onClick);
         m_typeVec = new Vector.<MiZangTypeItem>();
         m_rewardVec1 = new Vector.<MiZangRewradItem>();
         m_rewardVec2 = new Vector.<MiZangRewradItem>();
         m_rewardVec3 = new Vector.<MiZangRewradItem>();
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            if(_loc1_ < 3)
            {
               m_typeVec.push(new MiZangTypeItem(m_mainView["fla_type" + (_loc1_ + 1)],_loc1_ + 1));
            }
            m_rewardVec1.push(new MiZangRewradItem(m_mainView["fla_mcItem0" + (_loc1_ + 1)],_loc1_ + 1,1));
            m_rewardVec2.push(new MiZangRewradItem(m_mainView["fla_mcItem1" + (_loc1_ + 1)],_loc1_ + 1,2));
            m_rewardVec3.push(new MiZangRewradItem(m_mainView["fla_mcItem2" + (_loc1_ + 1)],_loc1_ + 1,3));
            _loc1_++;
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         MiZangSend.requestReward(0,0);
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            if(_loc1_ < 3)
            {
               m_typeVec[_loc1_].update();
            }
            m_rewardVec1[_loc1_].update();
            m_rewardVec2[_loc1_].update();
            m_rewardVec3[_loc1_].update();
            _loc1_++;
         }
         m_txtTime.text = this.getTimeDesc();
      }
      
      private function getTimeDesc() : String
      {
         var _loc4_:String = "";
         var _loc1_:String = "";
         var _loc3_:int = MiZangControl.getInstance().m_startTime;
         var _loc2_:int = MiZangControl.getInstance().m_endTime;
         _loc4_ = CommonUtils.getChangeTimeFormat(_loc3_,5);
         _loc1_ = CommonUtils.getChangeTimeFormat(_loc2_,5);
         return _loc4_ + " - " + _loc1_;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "MiZangPanel";
         mainViewClass = "SJ_MIZANG_Main";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
   }
}

