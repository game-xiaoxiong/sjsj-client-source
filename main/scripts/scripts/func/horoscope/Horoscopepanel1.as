package func.horoscope
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import func.signIn.nationday.NationDay20140928Control;
   import func.signIn.nationday.NationDay20140928Data;
   import uiComponent.tip.F_itemTip;
   
   public class Horoscopepanel1
   {
      
      private var m_content:MovieClip;
      
      private var m_btn1:SimpleButton;
      
      private var m_btn5:SimpleButton;
      
      private var m_btnGo:SimpleButton;
      
      private var m_BigReward:MovieClip;
      
      private var m_txtCounts:TextField;
      
      private var m_txtNums:TextField;
      
      private var REWARDLIST:Array = [10,20,40,80,130,200,300,800];
      
      private var m_rewardVec:Vector.<MovieClip>;
      
      private var m_txtRewardVec:Vector.<MovieClip>;
      
      private var m_rewardHadVec:Vector.<MovieClip>;
      
      private var m_cardList:Array;
      
      private var m_tipList:Array = ["品质灵丹*5","高级洗魂珠*1\n星辰之眼*50","高级洗魂珠*2","高级魂力自选包*5","黄阶纹章*10\n中级黄玉*3","高级洗魂珠*5","高级洗魂珠*10","神秘好礼，内含：\n高级洗魂珠*1\n彩星魂碎片箱（大）*1\n高级魂力自选包*1"];
      
      private var m_mcRedPoint:MovieClip;
      
      private var m_redPointCounts:TextField;
      
      private var m_animation:MovieClip;
      
      private var selectType:int;
      
      private var m_funcData:NationDay20140928Data;
      
      private var m_cardIdList:Array;
      
      private var m_rewardList:Array;
      
      public function Horoscopepanel1(param1:MovieClip)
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
         var _loc2_:int = 0;
         var _loc1_:horoscopeCardItem = null;
         m_txtCounts = m_content["fla_txtCounts"];
         m_txtNums = m_content["fla_txtNums"];
         m_mcRedPoint = m_content["fla_mcRedPoint"];
         m_mcRedPoint.visible = false;
         m_redPointCounts = m_mcRedPoint["fla_txtRedPointCounts"];
         m_redPointCounts.text = "0";
         m_BigReward = m_content["fla_mcIsBigReward"];
         m_BigReward.mouseEnabled = false;
         m_btn1 = m_content["fla_btnOne"];
         m_btn1.addEventListener("click",onCost1);
         m_btn5 = m_content["fla_btnFive"];
         m_btn5.addEventListener("click",onCost5);
         m_btnGo = m_content["fla_btnGo"];
         m_btnGo.addEventListener("click",onGo);
         m_rewardVec = new Vector.<MovieClip>();
         m_txtRewardVec = new Vector.<MovieClip>();
         m_rewardHadVec = new Vector.<MovieClip>();
         m_cardList = [];
         _loc2_ = 1;
         while(_loc2_ <= 8)
         {
            m_rewardVec.push(m_content["fla_rewrad" + _loc2_]);
            m_rewardVec[_loc2_ - 1].buttonMode = true;
            m_rewardVec[_loc2_ - 1].mouseEnabled = true;
            m_rewardVec[_loc2_ - 1].addEventListener("click",onClickReward);
            m_rewardVec[_loc2_ - 1].gotoAndStop(1);
            m_txtRewardVec.push(m_content["fla_txtReward" + _loc2_]);
            m_txtRewardVec[_loc2_ - 1].mouseEnabled = false;
            if(_loc2_ <= 7)
            {
               m_rewardHadVec.push(m_content["fla_mcHad" + _loc2_]);
               m_rewardHadVec[_loc2_ - 1].mouseEnabled = false;
               m_rewardHadVec[_loc2_ - 1].visible = false;
            }
            if(_loc2_ < 6)
            {
               _loc1_ = new horoscopeCardItem(m_content["fla_mcCardItem" + _loc2_] as MovieClip);
               m_cardList[_loc2_ - 1] = _loc1_;
            }
            _loc2_++;
         }
         m_funcData = NationDay20140928Control.getInstance().funcData;
         m_animation = m_content["fla_mcAnimation"] as MovieClip;
         m_animation.stop();
      }
      
      private function onClickReward(param1:MouseEvent) : void
      {
         var _loc2_:int = m_rewardVec.indexOf(MovieClip(param1.currentTarget));
         if(HoroscopeControl.getInstance().m_lotteryCount >= 300 && _loc2_ + 1 == 8)
         {
            HoroscopeSend.requestReward(300);
         }
         else
         {
            HoroscopeSend.requestReward(_loc2_ + 1);
         }
      }
      
      private function onCost1(param1:MouseEvent) : void
      {
         HoroscopeControl.getInstance().requestLottery(1);
         selectType = 0;
      }
      
      private function onCost5(param1:MouseEvent) : void
      {
         HoroscopeControl.getInstance().requestLottery(5);
         selectType = 1;
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         HoroscopeControl.getInstance().openGetPanel();
      }
      
      public function update() : void
      {
         var _loc4_:int = 0;
         var _loc1_:F_itemTip = null;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(!m_content)
         {
            return;
         }
         m_cardIdList = HoroscopeControl.getInstance().m_cardIdList;
         m_rewardList = HoroscopeControl.getInstance().m_rewardList;
         m_txtCounts.text = "当前已翻牌数:" + HoroscopeControl.getInstance().m_lotteryCount;
         m_txtNums.text = HoroscopeControl.getInstance().m_sandGlassNum;
         _loc4_ = 1;
         while(_loc4_ <= 8)
         {
            if(HoroscopeControl.getInstance().m_lotteryCount >= REWARDLIST[_loc4_ - 1])
            {
               m_rewardVec[_loc4_ - 1].gotoAndStop(2);
            }
            _loc1_ = new F_itemTip(m_content["fla_rewrad" + _loc4_]);
            _loc1_.tipWidth = 150;
            _loc1_.tipContent = m_tipList[_loc4_ - 1];
            _loc4_++;
         }
         _loc5_ = 0;
         while(_loc5_ < m_rewardList.length)
         {
            _loc3_ = int(m_rewardList[_loc5_]);
            m_rewardVec[_loc3_ - 1].gotoAndStop(1);
            m_rewardHadVec[_loc3_ - 1].visible = true;
            _loc5_++;
         }
         if(HoroscopeControl.getInstance().m_lotteryCount >= 300)
         {
            _loc2_ = int((HoroscopeControl.getInstance().m_lotteryCount - 300) / 50) - HoroscopeControl.getInstance().m_highestRewardCount;
            m_redPointCounts.text = _loc2_;
            m_mcRedPoint.visible = _loc2_ > 0;
            m_BigReward.visible = false;
            m_rewardVec[7].gotoAndStop(2);
         }
      }
      
      private function updateCardInfo() : void
      {
         var _loc2_:int = 0;
         var _loc1_:horoscopeCardItem = null;
         _loc1_ = null;
         m_animation.visible = false;
         if(selectType == 1)
         {
            _loc2_ = 1;
            while(_loc2_ <= 5)
            {
               _loc1_ = m_cardList[_loc2_ - 1];
               _loc1_.cardValue = int(m_cardIdList[_loc2_ - 1]);
               _loc2_++;
            }
         }
         else if(m_cardIdList.length == 1)
         {
            _loc1_ = m_cardList[2];
            _loc1_.cardValue = int(m_cardIdList[0]);
         }
      }
      
      private function flipAllCardToFace(param1:Boolean = true) : void
      {
         var _loc3_:int = 0;
         var _loc2_:horoscopeCardItem = null;
         _loc3_ = 1;
         while(_loc3_ <= 5)
         {
            _loc2_ = m_cardList[_loc3_ - 1];
            _loc2_.visible = selectType == 1;
            if(param1)
            {
               _loc2_.status = 1;
            }
            _loc2_.flipUp();
            _loc3_++;
         }
         var _loc4_:horoscopeCardItem = m_cardList[2];
         _loc4_.visible = true;
         this.starToShowReward();
      }
      
      public function showNotStart() : void
      {
         var _loc2_:int = 0;
         var _loc1_:horoscopeCardItem = null;
         _loc2_ = 1;
         while(_loc2_ <= 5)
         {
            _loc1_ = m_cardList[_loc2_ - 1];
            _loc1_.visible = false;
            _loc2_++;
         }
         m_animation.visible = true;
         m_animation.gotoAndStop(1);
      }
      
      public function AnimationStart() : void
      {
         updateSubmitInfo(false);
         if(selectType == 1)
         {
            m_animation.addEventListener("enterFrame",onEnterFrame);
            m_animation.gotoAndPlay(1);
         }
         else
         {
            m_animation.visible = false;
            m_animation.gotoAndPlay(1);
            updateCardInfo();
            flipAllCardToFace();
         }
         this.startToFly();
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         if(m_animation.currentFrame == m_animation.totalFrames)
         {
            m_animation.gotoAndStop(m_animation.totalFrames);
            updateCardInfo();
            flipAllCardToFace();
            m_animation.removeEventListener("enterFrame",onEnterFrame);
         }
      }
      
      private function startToFly() : void
      {
      }
      
      private function starToShowReward() : void
      {
         if(selectType == 1)
         {
            setTimeout(function():void
            {
               HoroscopeControl.getInstance().getReward();
               updateSubmitInfo(true);
            },800);
         }
         else
         {
            setTimeout(function():void
            {
               HoroscopeControl.getInstance().getReward();
               updateSubmitInfo(true);
            },500);
         }
      }
      
      private function updateSubmitInfo(param1:Boolean) : void
      {
         m_btn1.visible = param1;
         m_btn5.visible = param1;
         m_btn1.mouseEnabled = param1;
         m_btn5.mouseEnabled = param1;
      }
   }
}

