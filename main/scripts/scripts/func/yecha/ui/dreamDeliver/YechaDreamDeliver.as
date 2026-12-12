package func.yecha.ui.dreamDeliver
{
   import control.DelayManage;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import func.kingdom.PlayerKingdomControl;
   import func.yecha.YechaControl;
   import func.yecha.data.YechaData;
   import func.yecha.protocal.YechaSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   
   public class YechaDreamDeliver extends CommonWindow
   {
      
      private var m_btnCheckBed:SimpleButton;
      
      private var m_subMyBed:YechaDreamMyBed;
      
      private var m_subOtherBed:YechaDreamOtherBed;
      
      private var m_txtName:TextField;
      
      private var m_funcData:YechaData;
      
      private var m_dreamBagVec:Vector.<DreamBag>;
      
      private var m_curBagIndex:int;
      
      public function YechaDreamDeliver(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_subMyBed = new YechaDreamMyBed(m_mainView["fla_mcMyBed"],this,0);
         m_subOtherBed = new YechaDreamOtherBed(m_mainView["fla_mcOtherBed"],this,0);
         m_btnCheckBed = m_mainView["fla_btnCheckBed"];
         m_btnCheckBed.addEventListener("click",onCheckRecord);
         m_funcData = YechaControl.getInstance().funcData;
         m_txtName = m_mainView["fla_txtName"];
         m_dreamBagVec = new Vector.<DreamBag>();
         var _loc1_:int = 1;
         while(m_mainView["fla_mc" + _loc1_])
         {
            m_dreamBagVec.push(new DreamBag(m_mainView["fla_mc" + _loc1_],this,_loc1_));
            _loc1_++;
         }
      }
      
      private function onCheckRecord(param1:MouseEvent) : void
      {
         YechaControl.getInstance().showFuncPanel(5);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "YechaDreamDeliver";
         mainViewClass = "YechaDreamDeliver_SleepBed_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         super.updateWhenMainDataChange();
         m_subMyBed.abs_update();
         m_subOtherBed.abs_update();
         var _loc1_:int = int(m_funcData.currentShowKingdomData.playerData.id);
         var _loc4_:int = m_funcData.getDreamBagDataByPid(_loc1_).dreamBagHaveNum;
         _loc4_ = int(_loc4_ > 5 ? 5 : _loc4_);
         _loc2_ = 0;
         while(_loc2_ < _loc4_)
         {
            m_dreamBagVec[_loc2_].visible = true;
            _loc2_++;
         }
         _loc3_ = _loc4_;
         while(_loc3_ < m_dreamBagVec.length)
         {
            m_dreamBagVec[_loc3_].visible = false;
            _loc3_++;
         }
      }
      
      override protected function updateWhenShow() : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         super.updateWhenShow();
         m_subMyBed.visible = false;
         m_subOtherBed.visible = false;
         if(m_funcData.currentShowKingdomData == null)
         {
            m_funcData.currentShowKingdomData = PlayerKingdomControl.getInstance().getMyData();
         }
         if(m_funcData.currentShowKingdomData.playerData.id == GameData.me.id)
         {
            m_subMyBed.visible = true;
         }
         else
         {
            m_subOtherBed.visible = true;
         }
         var _loc2_:PlayerData = m_funcData.currentShowKingdomData.playerData;
         if(m_funcData.getDreamBagDataByPid(_loc2_.id).todayReceiveNum >= 99 && _loc2_.id != GameData.me.id)
         {
            PromptControl.getInstance().autoDestroyText("满床尽是美梦袋，没有你放的位置了");
            this.hide();
            return;
         }
         m_txtName.text = m_funcData.currentShowKingdomData.playerData.name;
         var _loc1_:int = int(m_funcData.currentShowKingdomData.playerData.id);
         var _loc5_:int = m_funcData.getDreamBagDataByPid(_loc1_).dreamBagHaveNum;
         _loc5_ = int(_loc5_ > 5 ? 5 : _loc5_);
         _loc3_ = 0;
         while(_loc3_ < _loc5_)
         {
            m_dreamBagVec[_loc3_].visible = true;
            _loc3_++;
         }
         _loc4_ = _loc5_;
         while(_loc4_ < m_dreamBagVec.length)
         {
            m_dreamBagVec[_loc4_].visible = false;
            _loc4_++;
         }
      }
      
      public function startShakeBag() : void
      {
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var _randomIndex:int;
         var requestOpenBag:* = function():void
         {
            m_dreamBagVec[m_curBagIndex].stopShake();
         };
         var _count:int = m_funcData.myDreamBagData.yechaDreamBagData.dreamBagHaveNum;
         if(_count < 1)
         {
            _str = "你没有别人给你挂的梦袋，快去招呼小伙伴来城池给你挂梦袋吧~";
            _prompt = new PromptMsgCanCallBack(_str,"系统提示",3);
            _prompt.yesLabel = "确认";
            PromptWindowControl.getInstance().prompt(_prompt);
         }
         else if(CommonUtils.checkBagEnoughWithNum(1,0))
         {
            if(_count > 5)
            {
               _randomIndex = CommonUtils.getRandomInRange(0,m_dreamBagVec.length - 1);
            }
            else
            {
               _randomIndex = _count - 1;
            }
            m_curBagIndex = _randomIndex;
            YechaControl.getInstance().savePoint(m_dreamBagVec[m_curBagIndex].content.localToGlobal(new Point(0,0)));
            m_dreamBagVec[m_curBagIndex].startShake();
            YechaSend.request_dream_bag_get_bag_reward(1);
            DelayManage.getInstance().doDelay(500,requestOpenBag);
         }
      }
   }
}

