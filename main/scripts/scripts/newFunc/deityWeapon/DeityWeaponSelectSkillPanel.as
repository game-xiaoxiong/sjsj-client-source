package newFunc.deityWeapon
{
   import cfg.Global;
   import data.GameData;
   import data.skill.SkillData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   import wx.core.UIComponent;
   
   public class DeityWeaponSelectSkillPanel extends UIComponent
   {
      
      private const ITEM_NUM:int = 12;
      
      private var m_content:MovieClip;
      
      private var m_btnClose:F_button;
      
      private var m_soulList:Vector.<OneSelectPassiveSkill>;
      
      private var m_mcActive:MovieClip;
      
      private var m_mcPassive:MovieClip;
      
      public function DeityWeaponSelectSkillPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         this.hasMask = true;
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_SkillForbidden_List") as MovieClip;
         this.addElementAt(m_content,0);
         m_mcActive = m_content["fla_mcActive"];
         m_mcPassive = m_content["fla_mcPassive"];
         m_btnClose = new F_button(m_content["fla_btnClose"] as SimpleButton);
         m_btnClose.addEventListener("click",onClose);
         m_soulList = new Vector.<OneSelectPassiveSkill>();
         _loc1_ = 1;
         while(_loc1_ <= 12)
         {
            m_soulList.push(new OneSelectPassiveSkill(m_content["fla_mcActiveSkill" + _loc1_] as MovieClip,_loc1_));
            _loc1_++;
         }
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      override public function show() : void
      {
         super.show();
      }
      
      public function updatePanel(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:SkillData = null;
         this.m_mcActive.visible = false;
         this.m_mcPassive.visible = true;
         var _loc2_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc5_++;
         }
         _loc4_ = 0;
         while(_loc4_ < 12)
         {
            _loc3_ = GameData.g_skillAll.getSkill(param1[_loc4_]);
            m_soulList[_loc4_].resetData(_loc3_);
            _loc4_++;
         }
      }
   }
}

