package func.nation
{
   import control.catchCat.CatchCatModule;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   
   public class UnitedNationsReputation
   {
      
      private var m_content:MovieClip;
      
      private var m_level:MovieClip;
      
      private var m_expBar:MovieClip;
      
      private var m_expTxt:F_label;
      
      private var m_nationName:F_label;
      
      private var m_avatar:MovieClip;
      
      private var m_txtPage:F_label;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_items:Vector.<UnitedNationsRewardItem>;
      
      private var m_curPageNum:int;
      
      private var m_maxPageNum:int;
      
      public function UnitedNationsReputation(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_items = new Vector.<UnitedNationsRewardItem>();
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_items.push(new UnitedNationsRewardItem(m_content["fla_mcItem" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_level = m_content["fla_mcReputationLevel"] as MovieClip;
         m_level.gotoAndStop(1);
         m_expBar = m_content["fla_mcExpBar"] as MovieClip;
         m_expBar.gotoAndStop(1);
         m_expTxt = new F_label(m_content["fla_txtExp"] as TextField);
         m_nationName = new F_label(m_content["fla_txtNationName"] as TextField);
         m_avatar = m_content["fla_mcSoulAvatar"] as MovieClip;
         m_avatar.gotoAndStop(1);
         CatchCatModule.getInstance().pushMovieClip(53,m_content["fla_mcCatchCatGuanfengWeapon"] as MovieClip);
         m_txtPage = new F_label(m_content["fla_txtPage"] as TextField);
         m_btnPrePage = m_content["fla_btnLeft"] as SimpleButton;
         m_btnPrePage.addEventListener("click",onPageChange);
         m_btnNextPage = m_content["fla_btnRight"] as SimpleButton;
         m_btnNextPage.addEventListener("click",onPageChange);
         m_curPageNum = 1;
      }
      
      private function onPageChange(param1:MouseEvent) : void
      {
         switch(param1.target)
         {
            case m_btnPrePage:
               if(m_curPageNum > 1)
               {
                  m_curPageNum = m_curPageNum - 1;
                  refreshPage();
               }
               break;
            case m_btnNextPage:
               if(m_curPageNum < m_maxPageNum)
               {
                  m_curPageNum = m_curPageNum + 1;
                  refreshPage();
               }
         }
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:int = int(UnitedNationsModule.getInstance().priData[1]);
         m_maxPageNum = (UnitedNationsXMLData.getInstance().getRewardCount(_loc2_) - 1) / 8 + 1;
         this.exp = UnitedNationsModule.getInstance().reputation[_loc2_];
         this.m_avatar.gotoAndStop(_loc2_);
         switch(_loc2_ - 1)
         {
            case 0:
               m_nationName.text = "魏国";
               break;
            case 1:
               m_nationName.text = "蜀国";
               break;
            case 2:
               m_nationName.text = "吴国";
               break;
            case 3:
               m_nationName.text = "群雄";
         }
         this.refreshPage();
      }
      
      private function refreshPage() : void
      {
         var _loc1_:UNRewardItemData = null;
         var _loc3_:int = 0;
         m_txtPage.text = m_curPageNum + "/" + m_maxPageNum;
         var _loc4_:int = int(UnitedNationsModule.getInstance().priData[1]);
         var _loc2_:int = (m_curPageNum - 1) * 8;
         _loc3_ = 0;
         while(_loc3_ < 8)
         {
            _loc1_ = UnitedNationsXMLData.getInstance().getRewardByNationAndIndex(_loc4_,_loc3_ + _loc2_);
            m_items[_loc3_].resetItem(_loc1_);
            _loc3_++;
         }
      }
      
      public function set exp(param1:int) : void
      {
         if(param1 < UnitedNationsXMLData.getInstance().minExp)
         {
            param1 = UnitedNationsXMLData.getInstance().minExp;
         }
         else if(param1 > UnitedNationsXMLData.getInstance().maxExp)
         {
            param1 = UnitedNationsXMLData.getInstance().maxExp;
         }
         var _loc2_:Object = UnitedNationsXMLData.getInstance().getLevelByExp(param1);
         m_level.gotoAndStop(_loc2_["level"]);
         var _loc5_:int = int(_loc2_["minExp"]);
         var _loc3_:int = int(_loc2_["maxExp"]);
         var _loc4_:int = _loc3_ - _loc5_;
         param1 -= _loc5_;
         m_expBar.gotoAndStop(int(param1 / _loc4_ * 100));
         m_expTxt.text = param1 + "/" + _loc4_;
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
   }
}

