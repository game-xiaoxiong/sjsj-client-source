package func.sportGameThird.ui.subPage
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import flash.display.DisplayObjectContainer;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.data.SportGamePassTittleConfigData;
   import func.sportGameThird.data.SportGamePassTittleConfigDataItem;
   import func.sportGameThird.protocal.SportSend;
   import func.sportGameThird.ui.SportGamePassTittleItem;
   import func.sportGameThird.ui.SportGameTopPassTitleItem;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.text.F_label;
   import utils.DateManage;
   import wx.core.UIComponent;
   
   public class SportGameSubPassTittle extends CommonSubUI
   {
      
      private const PASS_TITTLE_ARRAY:Array = [-1,158,159,160,161,162,163,164];
      
      private var m_vecTittle:Vector.<SportGamePassTittleItem>;
      
      private var m_txtTop:F_label;
      
      private var m_txtExplain:F_label;
      
      private var m_vecTopPlayer:Vector.<SportGameTopPassTitleItem>;
      
      private var m_iRefreshTime:Number;
      
      private var m_txtMyScore:F_label;
      
      public function SportGameSubPassTittle(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc3_:SportGameTopPassTitleItem = null;
         var _loc1_:SportGamePassTittleItem = null;
         super.abs_initChildrenName();
         m_vecTopPlayer = new Vector.<SportGameTopPassTitleItem>();
         _loc2_ = 1;
         while(_loc2_ <= 3)
         {
            _loc3_ = new SportGameTopPassTitleItem(m_content["fla_mcTop" + _loc2_]);
            m_vecTopPlayer.push(_loc3_);
            _loc2_++;
         }
         m_vecTittle = new Vector.<SportGamePassTittleItem>();
         _loc2_ = 1;
         while(_loc2_ <= PASS_TITTLE_ARRAY.length)
         {
            _loc1_ = new SportGamePassTittleItem(m_content["fla_mcTittle" + _loc2_],PASS_TITTLE_ARRAY[_loc2_ - 1]);
            m_vecTittle.push(_loc1_);
            _loc2_++;
         }
         m_txtTop = new F_label(m_content["fla_txtTopName"]);
         m_txtExplain = new F_label(m_content["fla_txtTopExplain"]);
         m_txtMyScore = new F_label(m_content["fla_txtMyScore"]);
         m_iRefreshTime = 0;
         RegisterEvent();
      }
      
      private function RegisterEvent() : void
      {
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "SportGameThirdPassTittle";
         m_className = "SportGameThirdPassTittle_Mc";
      }
      
      override public function abs_update() : void
      {
         var _loc6_:String = null;
         var _loc4_:PromptMsgCanCallBack = null;
         var _loc3_:int = 0;
         super.abs_update();
         if(GameData.me.country == 0)
         {
            _loc6_ = "你还没有加入国家,无法领取名将称号";
            _loc4_ = new PromptMsgCanCallBack(_loc6_,"系统提示",3);
            _loc4_.yesLabel = "确认";
            PromptWindowControl.getInstance().prompt(_loc4_);
         }
         var _loc5_:Number = Number(DateManage.getInstance().getTime().getTime());
         if(_loc5_ - m_iRefreshTime >= 10000)
         {
            SportSend.getGlobalNationTitle();
            m_iRefreshTime = _loc5_;
            return;
         }
         var _loc1_:SportGamePassTittleConfigDataItem = SportGamePassTittleConfigData.getInstance().GetPassTittle(-1);
         for each(var _loc2_:SportGamePassTittleItem in m_vecTittle)
         {
            _loc2_.Update();
         }
         m_txtTop.text = _loc1_.Desc;
         m_txtExplain.text = "※全服只有" + _loc1_.SportsNaxtionMaxCnt + "名,战绩被其他人超过后,自动取消称号";
         m_txtMyScore.text = SportGameThirdControl.getInstance().m_FinalGrade;
         var _loc7_:Array = SportGamePassTittleConfigData.getInstance().getOtherPlayer();
         if(_loc7_)
         {
            _loc3_ = 0;
            while(_loc3_ < 3)
            {
               m_vecTopPlayer[_loc3_].setPlayer(_loc7_[_loc3_]);
               _loc3_++;
            }
         }
      }
   }
}

