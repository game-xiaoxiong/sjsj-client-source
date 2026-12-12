package func.barracks.godCamp.godcampBless
{
   import event.LocalEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class GodCampBlessSubPage extends CommonSubUI
   {
      
      private var m_blessTypeVec:Vector.<GodCampBlessTypeItem>;
      
      private var m_btnBack:SimpleButton;
      
      public function GodCampBlessSubPage(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnBack = m_content["fla_btnBack"];
         m_btnBack.addEventListener("click",onBackClick);
         m_blessTypeVec = new Vector.<GodCampBlessTypeItem>();
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            m_blessTypeVec.push(new GodCampBlessTypeItem(m_content["fla_mcBlessType" + _loc1_],m_parentPanel,_loc1_));
            _loc1_++;
         }
      }
      
      private function onBackClick(param1:MouseEvent) : void
      {
         dispatchEvent(new LocalEvent("SUBPAGE_CLOSE"));
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_className = "GodCamp_Bless_Mc";
         m_resourceName = "GodCamp_Bless";
      }
      
      override public function abs_update() : void
      {
         var _loc1_:int = 0;
         super.abs_update();
         _loc1_ = 0;
         while(_loc1_ < m_blessTypeVec.length)
         {
            m_blessTypeVec[_loc1_].abs_update();
            _loc1_++;
         }
      }
   }
}

