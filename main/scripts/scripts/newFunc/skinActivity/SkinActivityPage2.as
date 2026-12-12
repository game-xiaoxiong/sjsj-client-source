package newFunc.skinActivity
{
   import debuge.SoulSkillAnimationController;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.newGuide.panel.GuideSoulSkillAnimation;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class SkinActivityPage2
   {
      
      private var m_content:MovieClip;
      
      private var m_mcContainer:MovieClip;
      
      private var m_vecItem:Vector.<SkinActivityItem>;
      
      private var m_btnBuy:SimpleButton;
      
      private var m_btnPrePage:F_button;
      
      private var m_btnNextPage:F_button;
      
      private var NumPage:int = 4;
      
      private var m_txtPage:F_label;
      
      private var _maxPage:int = 0;
      
      private var _curPage:int = 1;
      
      private var m_mallData:SkinActivityData;
      
      private var _skinList:Array = null;
      
      private var m_guideSoulSkillAnimation:GuideSoulSkillAnimation;
      
      public function SkinActivityPage2(param1:MovieClip)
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
         var _loc1_:int = 0;
         m_vecItem = new Vector.<SkinActivityItem>();
         _loc1_ = 1;
         while(_loc1_ <= NumPage)
         {
            m_vecItem.push(new SkinActivityItem(m_content["fla_mcActivitySkinList"]["fla_mcItem" + _loc1_]));
            _loc1_++;
         }
         var _loc2_:MovieClip = m_content["fla_mcContainer"];
         m_mcContainer = _loc2_["fla_mcContainer"];
         m_btnPrePage = new F_button(m_content["fla_mcActivitySkinList"]["fla_btnPageDown"]);
         m_btnNextPage = new F_button(m_content["fla_mcActivitySkinList"]["fla_btnPageUp"]);
         m_txtPage = new F_label(m_content["fla_mcActivitySkinList"]["fla_textPage"]);
         m_btnPrePage.visible = false;
         m_btnNextPage.visible = false;
         m_txtPage.visible = false;
         m_mallData = SkinActivityControl.getInstance().getCFGById(2);
         resetSkillAnimation(m_mallData);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_btnNextPage.addEventListener("click",onNextPage);
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _skinList = SkinActivityControl.getInstance().getCFGByType(1);
         if(_skinList.length % NumPage == 0)
         {
            _maxPage = _skinList.length / NumPage;
         }
         else
         {
            _maxPage = _skinList.length / NumPage + 1;
         }
         if(_skinList.length - 1 <= NumPage)
         {
            m_txtPage.text = "1/1";
            m_btnPrePage.enabled = false;
            m_btnNextPage.enabled = false;
         }
         else
         {
            m_txtPage.text = _curPage + "/" + _maxPage;
         }
         _loc1_ = 0;
         while(_loc1_ < NumPage)
         {
            _loc2_ = (_curPage - 1) * NumPage + _loc1_;
            m_vecItem[_loc1_].update(_skinList[_loc2_]);
            _loc1_++;
         }
      }
      
      public function resetSkillAnimation(param1:SkinActivityData) : void
      {
         if(m_guideSoulSkillAnimation)
         {
            m_guideSoulSkillAnimation.setSoulId(param1.soulId,param1.suitId);
            m_guideSoulSkillAnimation.resetPlayerData();
         }
         else
         {
            m_guideSoulSkillAnimation = SoulSkillAnimationController.instance.getSoulSkillAnimation(param1.soulId,param1.skillId,0,0,0,param1.suitId);
            m_guideSoulSkillAnimation.resetPlayerData();
            m_mcContainer.addChild(m_guideSoulSkillAnimation);
         }
         m_guideSoulSkillAnimation.onStand();
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(_curPage > 1)
         {
            _curPage = _curPage - 1;
            update();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(_curPage < _maxPage)
         {
            _curPage = _curPage + 1;
            update();
         }
      }
   }
}

