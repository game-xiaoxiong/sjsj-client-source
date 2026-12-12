package ui.newSoulSkill.forbidden
{
   import cfg.Global;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   import wx.core.UIComponent;
   
   public class ForbiddenSkillList extends UIComponent
   {
      
      private const ITEM_NUM:int = 12;
      
      private var m_content:MovieClip;
      
      private var m_btnClose:F_button;
      
      private var m_soulList:Vector.<OneForbiddenSkill>;
      
      private var m_mcActive:MovieClip;
      
      private var m_mcPassive:MovieClip;
      
      public function ForbiddenSkillList()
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
         m_soulList = new Vector.<OneForbiddenSkill>();
         _loc1_ = 1;
         while(_loc1_ <= 12)
         {
            m_soulList.push(new OneForbiddenSkill(m_content["fla_mcActiveSkill" + _loc1_] as MovieClip,_loc1_));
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
         this.updatePanel();
      }
      
      public function updatePanel() : void
      {
         var _loc5_:int = 0;
         var _loc1_:ForbiddenSkill = null;
         var _loc4_:int = 0;
         var _loc7_:PropBaseData = ForbiddenSkillControl.getInstance().forbiddenBall;
         if(!_loc7_)
         {
            this.hide();
            return;
         }
         this.m_mcActive.visible = ForbiddenSkillControl.getInstance().skillSlot != 21;
         this.m_mcPassive.visible = ForbiddenSkillControl.getInstance().skillSlot == 21;
         var _loc3_:Object = ForbiddenSkillControl.getInstance().getForbiddenInfo(_loc7_.specId);
         var _loc6_:Array = ForbiddenSkillControl.getInstance().getConfig(_loc7_.itemId);
         var _loc2_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc1_ = _loc6_[_loc5_];
            if(ForbiddenSkillControl.getInstance().skillSlot == 21)
            {
               if(_loc1_.type == 1)
               {
                  _loc2_.push(_loc1_);
               }
            }
            else if(_loc1_.type == 0)
            {
               _loc2_.push(_loc1_);
            }
            _loc5_++;
         }
         _loc4_ = 0;
         while(_loc4_ < 12)
         {
            m_soulList[_loc4_].resetData(_loc2_[_loc4_],_loc3_);
            _loc4_++;
         }
      }
   }
}

