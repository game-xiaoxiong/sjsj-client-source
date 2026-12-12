package func.soulLevelReward
{
   import cfg.Global;
   import control.AchieveRewardControl;
   import control.load.ResetBitmap;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   import uiComponent.window.F_refreshWindow;
   
   public class soulLevelRewardPanel extends F_refreshWindow
   {
      
      public static var soulIdList:Array;
      
      private const LOTTERY_COUNT:int = 3;
      
      private const BOX_COUNT:int = 10;
      
      private var m_lotteryItemVec:Vector.<SoulLevelLotteryItems>;
      
      private var m_boxItemVec:Vector.<SoulLevelBoxItems>;
      
      private var m_rotateMainView:MovieClip;
      
      private var m_txtCurLv:F_label;
      
      private var m_txtNextLv:F_label;
      
      private var m_curSoulPage:int;
      
      private var m_avatar:MovieClip;
      
      private var m_lotteryId:int;
      
      private var m_reward:PropBaseData;
      
      public function soulLevelRewardPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_barType = 2;
         m_resourceList = ["SoulLevelUpReward"];
         m_pageClass = [SoulLevelSoulPage];
         m_pageNames = ["GuanYu"];
      }
      
      override protected function addInit() : void
      {
         var _loc1_:int = 0;
         super.addInit();
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            m_boxItemVec[_loc1_].addInit();
            _loc1_++;
         }
         m_refreshMarkArr[m_curPage] = 1;
      }
      
      override protected function removeInit() : void
      {
         var _loc1_:int = 0;
         super.removeInit();
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            m_boxItemVec[_loc1_].removeInit();
            _loc1_++;
         }
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_Soul_LevelUp_Mc") as MovieClip;
         m_rotateMainView = m_mainView["fla_mcRotateReward"] as MovieClip;
         m_avatar = m_mainView["fla_mcGuanYu"] as MovieClip;
         m_avatar.addChild(new ResetBitmap("avatar_activity_wuhun100"));
         this.m_lotteryItemVec = new Vector.<SoulLevelLotteryItems>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            this.m_lotteryItemVec.push(new SoulLevelLotteryItems(m_rotateMainView["fla_mcLotteryItem" + (_loc1_ + 1)] as MovieClip,_loc1_));
            _loc1_++;
         }
         this.m_boxItemVec = new Vector.<SoulLevelBoxItems>();
         _loc2_ = 1;
         while(_loc2_ <= 10)
         {
            this.m_boxItemVec.push(new SoulLevelBoxItems(m_rotateMainView["fla_mcBox" + _loc2_] as MovieClip,_loc2_));
            _loc2_++;
         }
         m_txtCurLv = new F_label(m_rotateMainView["fla_txtCurLv"] as TextField);
         m_txtNextLv = new F_label(m_rotateMainView["fla_txtNextLv"] as TextField);
         m_txtNextLv.visible = false;
         super.createChildren();
         var _loc4_:int = int(m_pageArr[m_curPage].indexInParent);
         _loc3_ = 0;
         while(_loc3_ < m_pageClass.length)
         {
            m_pageArr[_loc3_ + 1].soulId = int(soulIdList[_loc3_]);
            m_pageArr[_loc3_ + 1].indexInParent = _loc4_;
            _loc3_++;
         }
         m_curSoulPage = m_curPage;
      }
      
      override protected function refreshPage(param1:int, param2:int = 0) : void
      {
         super.refreshPage(param1,param2);
         this.update();
      }
      
      override protected function switchTab(param1:int) : void
      {
         m_rotateMainView.visible = true;
         m_curSoulPage = param1;
         m_refreshMarkArr[param1] = 1;
         super.switchTab(param1);
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc4_:Array = SoulLevelRewardModule.getInstance().getSoulRewardInfo(soulIdList[m_curSoulPage - 1]);
         if(!_loc4_)
         {
            return;
         }
         _loc2_ = 1;
         while(_loc2_ <= 10)
         {
            m_boxItemVec[_loc2_ - 1].status = _loc4_[_loc2_];
            _loc2_++;
         }
         var _loc3_:int = int(_loc4_[0]);
         var _loc1_:int = 10 - _loc3_ % 10;
         if(_loc1_ == 0)
         {
            _loc1_ = 10;
         }
         if(_loc3_ == 100)
         {
            m_txtCurLv.text = "当前等级：Lv" + _loc3_.toString() + "(等级已满)";
         }
         else
         {
            m_txtCurLv.text = "当前等级：Lv" + _loc3_.toString() + " 距离下一个宝箱还有" + _loc1_ + "级";
         }
      }
      
      public function getCurSoulId() : int
      {
         if(soulIdList[m_curPage - 1])
         {
            return soulIdList[m_curPage - 1];
         }
         return 0;
      }
      
      public function startRotate(param1:int) : void
      {
         m_lotteryId = param1;
         m_lotteryItemVec[m_lotteryId].rotateStart();
         Global.g_LocalEvents.addEventListener("LOTTERY_RESPONSE",onRotateStop);
      }
      
      public function prepareRotate() : void
      {
         this.removeInit();
      }
      
      private function onRotateStop(param1:LocalEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("LOTTERY_RESPONSE",onRotateStop);
         var _loc2_:int = int(param1.Parameter);
         m_reward = SoulLevelLotteryControl.getInstance().getRewardById(_loc2_);
         m_lotteryItemVec[m_lotteryId].rotateStop(_loc2_,onRotateEnd);
      }
      
      private function onRotateEnd() : void
      {
         this.addInit();
         if(m_reward)
         {
            AchieveRewardControl.getInstance().openOneInfoPanel(m_reward);
         }
      }
      
      public function openToPageBySoulId(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < soulIdList.length)
         {
            _loc3_ = int(soulIdList[_loc2_]);
            if(_loc3_ == param1)
            {
               openToPage(_loc2_ + 1);
               break;
            }
            _loc2_++;
         }
      }
   }
}

