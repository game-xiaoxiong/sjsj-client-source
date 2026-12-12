package ui.newSoulSkill.Wish
{
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.newSoulSkill.SoulSkillControl;
   import ui.prompt.PromptControl;
   import uiComponent.checkBox.F_checkBoxGroup;
   
   public class SoulSkillEnhanceWish extends CommonWindow
   {
      
      private static const ATTR:Array = [["MAX_HP",100,"气血"],["ATK",102,"攻击"],["DEF",103,"防御"],["CRITICAL",104,"暴击"],["PARRY",105,"闪避"],["TEN",106,"坚韧"],["HIT",107,"命中"]];
      
      private var m_btnSure:SimpleButton;
      
      private var m_btnCancle:SimpleButton;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_selectBoxIndex:int;
      
      private var m_attrVec:Vector.<TextField>;
      
      private var m_xingYuanVec:Vector.<SoulSkillEnhanceWishItem>;
      
      private var m_attrType:int;
      
      private var m_ciTiaoId:int;
      
      private var m_attrId:int;
      
      private var m_attrIdVec:Array;
      
      public function SoulSkillEnhanceWish()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:TextField = null;
         super.abs_initChildrenName();
         m_mainView.y = 140;
         m_mainView.x = 300;
         m_btnSure = m_mainView["fla_btnSure"];
         m_btnSure.addEventListener("click",onSure);
         m_btnCancle = m_mainView["fla_btnCancle"];
         m_btnCancle.addEventListener("click",onCancle);
         m_xingYuanVec = new Vector.<SoulSkillEnhanceWishItem>();
         _loc2_ = 0;
         while(_loc2_ < 8)
         {
            m_xingYuanVec.push(new SoulSkillEnhanceWishItem(m_mainView["fla_mcXingYuan" + (_loc2_ + 1)],_loc2_ + 1));
            _loc2_++;
         }
         m_checkboxGroup = new F_checkBoxGroup();
         m_attrVec = new Vector.<TextField>();
         _loc3_ = 1;
         while(_loc3_ <= 4)
         {
            m_checkboxGroup.pushCheckBoxMc(m_mainView["fla_checkBox" + _loc3_] as MovieClip);
            (m_mainView["fla_checkBox" + _loc3_] as MovieClip).visible = false;
            _loc1_ = m_mainView["fla_textSelectAttr" + _loc3_];
            _loc1_.text = "";
            m_attrVec.push(_loc1_);
            _loc3_++;
         }
         m_checkboxGroup.selectLimit = 1;
         m_checkboxGroup.addEventListener("click",onCheckBoxClick);
         m_selectBoxIndex = 0;
      }
      
      public function update() : void
      {
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         m_attrId = 0;
         m_attrIdVec = [];
         SoulSkillControl.getInstance().m_ciTiaoNameVec = [];
         var _loc1_:Array = SoulSkillControl.getInstance().getCiTiaoRatioDescByType(m_attrType);
         _loc5_ = 0;
         while(_loc5_ < 8)
         {
            m_xingYuanVec[_loc5_].resetDate();
            m_xingYuanVec[_loc5_].update(_loc1_[_loc5_],m_attrType);
            SoulSkillControl.getInstance().m_ciTiaoNameVec.push(_loc1_[_loc5_]["Name"]);
            _loc5_++;
         }
         _loc8_ = 1;
         while(_loc8_ <= 4)
         {
            (m_mainView["fla_checkBox" + _loc8_] as MovieClip).visible = false;
            m_attrVec[_loc8_ - 1].text = "";
            m_attrVec[_loc8_ - 1].visible = false;
            _loc8_++;
         }
         var _loc2_:int = 7;
         var _loc3_:Array = [];
         var _loc9_:Array = [];
         if(m_attrType == 1)
         {
            _loc3_ = SoulSkillControl.getInstance().readAttrTypeFromXML(_loc1_[0]["RandomAttr"]);
            _loc9_ = SoulSkillControl.getInstance().m_xingYuanWishList1;
         }
         else
         {
            _loc3_ = SoulSkillControl.getInstance().readAttrTypeFromXML(_loc1_[6]["RandomAttr"]);
            _loc9_ = SoulSkillControl.getInstance().m_xingYuanWishList2;
         }
         _loc6_ = 0;
         while(_loc6_ < 7)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc3_.length)
            {
               if(_loc3_[_loc7_][0] == ATTR[_loc6_][0])
               {
                  _loc4_ = int(ATTR[_loc6_][1]);
                  (m_mainView["fla_checkBox" + (_loc7_ + 1)] as MovieClip).visible = true;
                  m_attrVec[_loc7_].text = SoulSkillControl.getInstance().getAtterDesc(_loc2_,_loc4_);
                  m_attrVec[_loc7_].visible = true;
                  m_attrIdVec.push(_loc4_);
                  if(_loc4_ == _loc9_[1])
                  {
                     SoulSkillControl.getInstance().m_xingYuanAttrSelectIndex = _loc7_ + 1;
                  }
               }
               _loc7_++;
            }
            _loc6_++;
         }
         if(_loc9_[0] != 0)
         {
            if(m_selectBoxIndex > 0)
            {
               SoulSkillControl.getInstance().m_xingYuanAttrSelectIndex = m_selectBoxIndex;
               m_checkboxGroup.selectItem(m_selectBoxIndex);
            }
            else if(m_selectBoxIndex == 0 && SoulSkillControl.getInstance().m_xingYuanAttrSelectIndex != 0)
            {
               m_checkboxGroup.selectItem(SoulSkillControl.getInstance().m_xingYuanAttrSelectIndex);
            }
         }
         else if(m_selectBoxIndex > 0)
         {
            m_checkboxGroup.selectItem(m_selectBoxIndex);
         }
      }
      
      public function setData(param1:Object) : void
      {
         m_attrType = param1;
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_checkboxGroup.firstSelectedItem());
         if(m_selectBoxIndex == _loc2_)
         {
            m_checkboxGroup.cleanSelected();
            m_selectBoxIndex = 0;
         }
         else
         {
            m_selectBoxIndex = _loc2_;
         }
         update();
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         var _index1:Boolean;
         var _index2:Boolean;
         var _ciTiaoCfgList:Array;
         var _Name:String;
         var _msg:String;
         var _prompt:PromptMsgCanCallBack;
         var evt:MouseEvent = param1;
         var onSetWish:* = function():void
         {
            SoulSkillEnhanceWishSend.requestWishSet(m_attrType,m_ciTiaoId,m_attrId);
         };
         var _ciTiaoName:String = "";
         var _wishList:Array = [];
         if(m_attrType == 1)
         {
            _wishList = SoulSkillControl.getInstance().m_xingYuanWishList1;
         }
         else
         {
            _wishList = SoulSkillControl.getInstance().m_xingYuanWishList2;
         }
         if(SoulSkillControl.getInstance().m_xingYuanSelectIndex == 0)
         {
            _index1 = _wishList[0] == 0;
            _ciTiaoName = SoulSkillControl.getInstance().m_ciTiaoNameVec[SoulSkillControl.getInstance().m_ciTiaoSetIndex - 1];
         }
         else
         {
            _index1 = false;
            _ciTiaoName = SoulSkillControl.getInstance().m_ciTiaoNameVec[SoulSkillControl.getInstance().m_xingYuanSelectIndex - 1];
         }
         if(m_selectBoxIndex == 0 && SoulSkillControl.getInstance().m_xingYuanAttrSelectIndex != 0)
         {
            m_attrId = this.m_attrIdVec[SoulSkillControl.getInstance().m_xingYuanAttrSelectIndex - 1];
         }
         else
         {
            m_attrId = this.m_attrIdVec[m_selectBoxIndex - 1];
         }
         _index2 = m_attrId == 0;
         if(_index1 || _index2)
         {
            PromptControl.getInstance().autoDestroyText("当前没有选好心愿");
            return;
         }
         _ciTiaoCfgList = SoulSkillControl.getInstance().ciTiaoCfgList1;
         for each(_xml in _ciTiaoCfgList)
         {
            if(_xml && !(_xml is String))
            {
               _Name = _xml["Name"];
               if(_ciTiaoName == _Name)
               {
                  m_ciTiaoId = int(_xml["Id"]);
               }
            }
         }
         trace("心愿池类型:" + m_attrType,",心愿词条Id:" + m_ciTiaoId + "（" + _ciTiaoName + "）,心愿属性Id:" + m_attrId);
         _msg = "是否将<font color=\'#FF6600\'>" + _ciTiaoName + "(" + SoulSkillControl.getInstance().getAtterDesc(7,m_attrId) + ")</font>设置为心愿？";
         _prompt = new PromptMsgCanCallBack(_msg,"提示",2,onSetWish);
         PromptWindowControl.getInstance().prompt(_prompt);
      }
      
      private function onCancle(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SoulSkillPanel";
         mainViewClass = "Fla_SkillSlotEnhanc_XuYuan";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         SoulSkillControl.getInstance().m_xingYuanSelectIndex = 0;
         SoulSkillControl.getInstance().m_xingYuanAttrSelectIndex = 0;
         SoulSkillControl.getInstance().m_selectBox = [0,0,0,0,0,0,0,0];
         m_selectBoxIndex = 0;
         m_checkboxGroup.cleanSelected();
         m_selectBoxIndex = 0;
         m_attrId = 0;
         m_attrIdVec = [];
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
   }
}

