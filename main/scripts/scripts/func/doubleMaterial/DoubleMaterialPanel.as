package func.doubleMaterial
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import newFunc.ActivityControl;
   import newFunc.ActivitySend;
   import ui.commonComponent.CommonWindow;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.tip.F_itemTip;
   import utils.LinkUtils;
   
   public class DoubleMaterialPanel extends CommonWindow
   {
      
      private var m_btnTabVec:Vector.<SimpleButton>;
      
      private var m_mcProgress:MovieClip;
      
      private var m_txtTotalCount:TextField;
      
      private var m_txtLeftCount:TextField;
      
      private var m_gunziEffVec:Vector.<MovieClip>;
      
      private var m_gridVec:Vector.<GridItem>;
      
      private var m_progress:Array = [];
      
      private var PROGRESS:Array = [20,40,60,100];
      
      private var m_help:F_itemTip;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_selectBoxIndex:int;
      
      private var m_isCheckBoxInited:Boolean = false;
      
      public function DoubleMaterialPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Object = null;
         var _loc3_:int = 0;
         super.abs_initChildrenName();
         m_btnTabVec = new Vector.<SimpleButton>();
         m_gunziEffVec = new Vector.<MovieClip>();
         m_gridVec = new Vector.<GridItem>();
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            m_btnTabVec.push(m_mainView["fla_btnTab" + (_loc2_ + 1)]);
            m_btnTabVec[_loc2_].addEventListener("click",onClick);
            if(_loc2_ < 4)
            {
               _loc1_ = ActivityControl.getInstance().getRewardDataById(_loc2_ + 1);
               m_progress.push(int(_loc1_["Cnt"]));
               m_gunziEffVec.push(m_mainView["fla_mcEff" + (_loc2_ + 1)]);
               m_gunziEffVec[_loc2_].gotoAndStop(1);
               m_gridVec.push(new GridItem(m_mainView["fla_mcGrid" + (_loc2_ + 1)],_loc2_ + 1));
               m_gridVec[_loc2_].setBaseData(_loc1_,"LABORGLORY");
            }
            _loc2_++;
         }
         m_mcProgress = m_mainView["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_txtTotalCount = m_mcProgress["fla_mcPercentage"];
         m_txtTotalCount.text = "0";
         m_txtLeftCount = m_mainView["fla_txtLeftCount"];
         m_txtLeftCount.text = "0";
         m_help = new F_itemTip(m_mainView["fla_btnHelp"]);
         m_help.tipWidth = 420;
         m_help.tipContent = "活动说明：\n1.活动期间，需要主动勾选副本才能生效双倍。\n2.勾选副本的翻牌奖励、经验奖励和品质灵丹奖励双倍！\n3.副本包括过关斩将、秣马厉兵、剑冢、时空漩涡、天地宝鉴副本、玄冥谷副本、异域国度、远航副本。\n4.勾选试练塔（秣马厉兵）、天地宝鉴副本进入后即扣除双倍产出次数。\n5.双倍产出次数自活动开启后每日增加20次，增加至活动第7日，一共140次。";
         m_checkboxGroup = new F_checkBoxGroup();
         _loc3_ = 1;
         while(_loc3_ <= 5)
         {
            m_checkboxGroup.pushCheckBoxMc(m_mainView["fla_checkBox" + _loc3_] as MovieClip);
            _loc3_++;
         }
         m_checkboxGroup.addEventListener("click",onClickCheckBox);
      }
      
      public function update() : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         var _loc1_:Array = ActivityControl.getInstance().m_rewardList;
         var _loc2_:int = ActivityControl.getInstance().m_totalCount;
         var _loc3_:int = ActivityControl.getInstance().m_totalCountFM;
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            m_gridVec[_loc4_].update(_loc1_,_loc2_);
            m_gunziEffVec[_loc4_].gotoAndStop(1);
            _loc4_++;
         }
         if(_loc2_ >= _loc3_)
         {
            _loc2_ = _loc3_;
         }
         m_txtTotalCount.text = _loc2_;
         m_txtLeftCount.text = _loc3_ - _loc2_ + "/" + _loc3_;
         m_mcProgress.gotoAndStop(1);
         _loc5_ = 0;
         while(_loc5_ < m_progress.length)
         {
            if(_loc2_ >= m_progress[_loc5_])
            {
               m_gunziEffVec[_loc5_].gotoAndStop(2);
               m_mcProgress.gotoAndStop(this.PROGRESS[_loc5_]);
            }
            if(_loc1_ != null)
            {
               _loc6_ = 0;
               while(_loc6_ < _loc1_.length)
               {
                  if(_loc1_[_loc6_] == _loc5_ + 1)
                  {
                     m_gunziEffVec[_loc5_].gotoAndStop(1);
                  }
                  _loc6_++;
               }
            }
            _loc5_++;
         }
         if(!m_isCheckBoxInited)
         {
            refreshCheckBoxState();
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_btnTabVec.indexOf(SimpleButton(param1.currentTarget));
         var _loc3_:Array = [[1,34],[1,13],[1,27],[2,227502],[1,23]];
         LinkUtils.gotoTask(_loc3_[_loc2_][0],_loc3_[_loc2_][1]);
         ActivityControl.getInstance().closeDoubleMaterial();
      }
      
      private function onClickCheckBox(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_checkboxGroup.lastChangeIndex);
         var _loc4_:Array = m_checkboxGroup.getSelectedArr();
         var _loc3_:int = _loc4_.indexOf(_loc2_) != -1 ? 1 : 0;
         ActivitySend.requestSetDoubleMaterial(_loc2_,_loc3_);
      }
      
      private function refreshCheckBoxState() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Array = ActivityControl.getInstance().m_setList;
         if(!_loc2_)
         {
            return;
         }
         m_checkboxGroup.cleanSelected();
         _loc1_ = 0;
         while(_loc1_ < _loc2_.length && _loc1_ < 5)
         {
            if(int(_loc2_[_loc1_]) == 1)
            {
               m_checkboxGroup.selectItem(_loc1_ + 1);
            }
            _loc1_++;
         }
         m_isCheckBoxInited = true;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "WuYiPoster";
         mainViewClass = "SJ_DoubleMaterial_Main";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         m_isCheckBoxInited = false;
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
         m_isCheckBoxInited = false;
         update();
      }
   }
}

