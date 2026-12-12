package func.emojiSystem
{
   import cfg.Global;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import wx.events.ItemClickEvent;
   
   public class EmojiSystemPanel extends CommonWindow
   {
      
      private static const ITEM_NUM:int = 9;
      
      private static const SelectLVL:Array = [0,1,2];
      
      private var m_categoryBar:F_tabBar;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_emojiItemVec:Vector.<EmojiSystemItem>;
      
      private var m_currentItem:EmojiSystemItem;
      
      private var m_btnPageUp:SimpleButton;
      
      private var m_btnPageDown:SimpleButton;
      
      private var m_textPage:F_label;
      
      private var m_curPage:int;
      
      private var m_maxPage:int;
      
      private var m_tpye:int = 0;
      
      private var m_dataControl:EmojiSystemControl;
      
      private var m_mcPlayer:MovieClip;
      
      private var m_btnArr:Vector.<SimpleButton>;
      
      private var m_mcW:MovieClip;
      
      private var m_mcA:MovieClip;
      
      private var m_mcS:MovieClip;
      
      private var m_mcD:MovieClip;
      
      private var m_mcEmojiW:MovieClip;
      
      private var m_mcEmojiA:MovieClip;
      
      private var m_mcEmojiS:MovieClip;
      
      private var m_mcEmojiD:MovieClip;
      
      private var m_tip:F_itemTip;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_mcLevel:MovieClip;
      
      private var m_selectIndex:int;
      
      public function EmojiSystemPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         m_dataControl = EmojiSystemControl.getInstance();
         super.abs_initChildrenName();
         m_mcPlayer = m_mainView["fla_mcPlayer"];
         if(GameData.me.sex == 0)
         {
            m_mcPlayer.gotoAndStop(1);
         }
         else
         {
            m_mcPlayer.gotoAndStop(2);
         }
         m_mcLevel = m_mainView["fla_mcLevel"] as MovieClip;
         m_checkboxGroup = new F_checkBoxGroup();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_checkboxGroup.pushCheckBoxMc(m_mcLevel["fla_checkBox" + _loc1_] as MovieClip);
            _loc1_++;
         }
         m_checkboxGroup.selectLimit = 1;
         m_selectIndex = getDefaultCheckIndex();
         m_checkboxGroup.selectItem(m_selectIndex);
         m_checkboxGroup.addEventListener("click",onCheckBoxClick);
         m_categoryBar = new F_tabBar();
         m_categoryBar.pushSimpleBtn(m_mainView["fla_category0"] as SimpleButton);
         m_categoryBar.pushSimpleBtn(m_mainView["fla_category1"] as SimpleButton);
         m_categoryBar.pushSimpleBtn(m_mainView["fla_category2"] as SimpleButton);
         m_categoryBar.pushSimpleBtn(m_mainView["fla_category3"] as SimpleButton);
         m_categoryBar.selectIndex = 1;
         m_categoryBar.addEventListener("itemClick",onCategoryItemClick);
         m_btnArr = new Vector.<SimpleButton>();
         m_emojiItemVec = new Vector.<EmojiSystemItem>();
         _loc1_ = 0;
         while(_loc1_ < 9)
         {
            if(_loc1_ < 4)
            {
               m_btnArr.push(m_mainView["fla_btn" + _loc1_] as SimpleButton);
               m_btnArr[_loc1_].addEventListener("click",onSuppot);
            }
            m_emojiItemVec.push(new EmojiSystemItem(m_mainView["fla_emojiItem" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_btnPageUp = m_mainView["fla_mcPage"]["fla_btnPageUp"] as SimpleButton;
         m_btnPageDown = m_mainView["fla_mcPage"]["fla_btnPageDown"] as SimpleButton;
         m_textPage = new F_label(m_mainView["fla_mcPage"]["fla_textPage"] as TextField);
         m_btnPageUp.addEventListener("click",onPageUp);
         m_btnPageDown.addEventListener("click",onPageDown);
         m_curPage = 1;
         m_btnHelp = m_mainView["fla_btnHelp"] as SimpleButton;
         m_tip = new F_itemTip(m_btnHelp);
         m_tip.tipWidth = 320;
         m_tip.tipContent = "解释说明：\n1.点击装备表情预览框后，再从右侧选择表情即可完成表情装备；\n\n2.在战斗中按P唤出表情系统，按快捷键即可使用相应的表情；\n3.在战斗中按P唤出表情系统时，武魂将处于无法行动状态，直至表情选择完成或表情系统关闭；\n4.再次按P键可关闭表情系统。";
         m_mcW = m_mainView["fla_mcW"];
         m_mcA = m_mainView["fla_mcA"];
         m_mcS = m_mainView["fla_mcS"];
         m_mcD = m_mainView["fla_mcD"];
      }
      
      private function getDefaultCheckIndex() : int
      {
         var _loc1_:int = 0;
         m_selectIndex = 1;
         _loc1_ = 1;
         while(_loc1_ < SelectLVL.length)
         {
            if(EmojiSystemControl.getInstance().selected == SelectLVL[_loc1_])
            {
               m_selectIndex = _loc1_;
               break;
            }
            _loc1_++;
         }
         return m_selectIndex;
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_checkboxGroup.firstSelectedItem());
         if(m_selectIndex != _loc2_)
         {
            m_selectIndex = _loc2_;
            EmojiSystemControl.getInstance().selected = SelectLVL[_loc2_];
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "EmojiSystem";
         mainViewClass = "EmojiSystemPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         update();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      override public function hide() : void
      {
         super.hide();
         EmojiSystemControl.changeId = -1;
      }
      
      private function onSuppot(param1:MouseEvent) : void
      {
         EmojiSystemControl.Selected = true;
         PromptControl.getInstance().autoDestroyText("请选择添加表情");
         switch(param1.target.name)
         {
            case "fla_btn0":
               EmojiSystemControl.changeId = 0;
               break;
            case "fla_btn1":
               EmojiSystemControl.changeId = 1;
               break;
            case "fla_btn2":
               EmojiSystemControl.changeId = 2;
               break;
            case "fla_btn3":
               EmojiSystemControl.changeId = 3;
         }
         selectedState();
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            update();
         }
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            update();
         }
      }
      
      private function onCategoryItemClick(param1:ItemClickEvent) : void
      {
         this.switchTab(param1.index);
      }
      
      public function switchTab(param1:int) : void
      {
         if(param1 != m_categoryBar.selectIndex)
         {
            this.m_categoryBar.setSelectIndexWithoutDispatchEvent(param1);
         }
         m_tpye = param1 - 1;
         update();
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         EmojiSystemControl.Selected = false;
         var _loc3_:int = m_dataControl.getLengthByNation(m_tpye);
         m_maxPage = (_loc3_ + 9 - 1) / 9;
         if(m_maxPage <= 0)
         {
            m_maxPage = 1;
         }
         if(m_curPage > m_maxPage)
         {
            m_curPage = m_maxPage;
         }
         m_textPage.text = m_curPage + "/" + m_maxPage;
         _loc1_ = 0;
         while(_loc1_ < 9)
         {
            m_emojiItemVec[_loc1_].upDate(m_dataControl.getEmojiDataByNationAndIndex(m_tpye,(m_curPage - 1) * 9 + _loc1_));
            _loc1_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            m_btnArr[_loc2_].visible = true;
            _loc2_++;
         }
         selectedState();
      }
      
      public function selectedState() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            if(_loc1_ == EmojiSystemControl.changeId)
            {
               m_btnArr[_loc1_].visible = false;
            }
            else
            {
               m_btnArr[_loc1_].visible = true;
            }
            _loc1_++;
         }
         if(m_mcEmojiW)
         {
            m_mcEmojiW.parent.removeChild(m_mcEmojiW);
            m_mcEmojiW = null;
         }
         m_mcEmojiW = Global.g_ResourcesManager.getResForDisObj("Fla_Emoji_" + EmojiSystemControl.m_btnWEmojiId) as MovieClip;
         if(m_mcEmojiW)
         {
            m_mcEmojiW.scaleX = 0.6;
            m_mcEmojiW.scaleY = 0.6;
            m_mcEmojiW.x = 1;
            m_mcEmojiW.y = 1;
            m_mcW.addChild(m_mcEmojiW);
         }
         if(m_mcEmojiA)
         {
            m_mcEmojiA.parent.removeChild(m_mcEmojiA);
            m_mcEmojiA = null;
         }
         m_mcEmojiA = Global.g_ResourcesManager.getResForDisObj("Fla_Emoji_" + EmojiSystemControl.m_btnAEmojiId) as MovieClip;
         if(m_mcEmojiA)
         {
            m_mcEmojiA.scaleX = 0.6;
            m_mcEmojiA.scaleY = 0.6;
            m_mcEmojiA.x = 1;
            m_mcEmojiA.y = 1;
            m_mcA.addChild(m_mcEmojiA);
         }
         if(m_mcEmojiS)
         {
            m_mcEmojiS.parent.removeChild(m_mcEmojiS);
            m_mcEmojiS = null;
         }
         m_mcEmojiS = Global.g_ResourcesManager.getResForDisObj("Fla_Emoji_" + EmojiSystemControl.m_btnSEmojiId) as MovieClip;
         if(m_mcEmojiS)
         {
            m_mcEmojiS.scaleX = 0.6;
            m_mcEmojiS.scaleY = 0.6;
            m_mcEmojiS.x = 1;
            m_mcEmojiS.y = 1;
            m_mcS.addChild(m_mcEmojiS);
         }
         if(m_mcEmojiD)
         {
            m_mcEmojiD.parent.removeChild(m_mcEmojiD);
            m_mcEmojiD = null;
         }
         m_mcEmojiD = Global.g_ResourcesManager.getResForDisObj("Fla_Emoji_" + EmojiSystemControl.m_btnDEmojiId) as MovieClip;
         if(m_mcEmojiD)
         {
            m_mcEmojiD.scaleX = 0.6;
            m_mcEmojiD.scaleY = 0.6;
            m_mcEmojiD.x = 1;
            m_mcEmojiD.y = 1;
            m_mcD.addChild(m_mcEmojiD);
         }
      }
   }
}

