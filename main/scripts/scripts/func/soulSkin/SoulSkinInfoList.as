package func.soulSkin
{
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.soul.Send;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.text.F_label;
   import utils.FCopyObj;
   
   public class SoulSkinInfoList
   {
      
      private var m_content:MovieClip;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPage:F_label;
      
      private var _numPage:int = 5;
      
      private var _maxPage:int = 0;
      
      private var _curPage:int = 1;
      
      private var _soulData:SoulSlotData;
      
      private var _skinList:Array = null;
      
      private var m_previewView:SoulSkinInfoPreview;
      
      private var m_skinItems:Vector.<SoulSkinListItem>;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_selectIndex:int;
      
      private var m_mcMask:MovieClip;
      
      private var _isSet:Boolean;
      
      private var m_pageIndex:int;
      
      public function SoulSkinInfoList(param1:MovieClip, param2:SoulSkinInfoPreview)
      {
         super();
         m_content = param1;
         m_previewView = param2;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         m_skinItems = new Vector.<SoulSkinListItem>();
         _loc1_ = 1;
         while(_loc1_ <= _numPage)
         {
            m_skinItems.push(new SoulSkinListItem(m_content["fla_mcItem" + _loc1_] as MovieClip,_loc1_));
            _loc1_++;
         }
         m_btnPrePage = m_content["fla_btnPageDown"] as SimpleButton;
         m_btnNextPage = m_content["fla_btnPageUp"] as SimpleButton;
         m_txtPage = new F_label(m_content["fla_textPage"] as TextField);
         m_mcMask = m_content["fla_mcMask"];
         m_checkboxGroup = new F_checkBoxGroup();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_checkboxGroup.pushCheckBoxMc(m_mcMask["fla_checkBox" + _loc1_] as MovieClip);
            _loc1_++;
         }
         m_checkboxGroup.selectLimit = 1;
         m_selectIndex = 2;
         m_checkboxGroup.selectItem(m_selectIndex);
         m_checkboxGroup.addEventListener("click",onCheckBoxClick);
      }
      
      private function getDefaultCheckIndex() : int
      {
         m_selectIndex = 2;
         if(this._soulData.ball.maskStatus == 1)
         {
            m_selectIndex = 1;
         }
         return m_selectIndex;
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_checkboxGroup.firstSelectedItem());
         var _loc3_:int = 0;
         if(m_selectIndex != _loc2_)
         {
            m_selectIndex = _loc2_;
            if(_loc2_ == 1)
            {
               _loc3_ = 1;
            }
            _isSet = true;
            Send.sendSoulMaskStatus(this._soulData.slotId,_loc3_);
         }
      }
      
      public function refresh() : void
      {
         var _loc8_:Array = null;
         var _loc1_:Array = null;
         var _loc5_:Object = null;
         var _loc6_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:Boolean = false;
         var _loc7_:int = 0;
         var _loc2_:Array = null;
         this.m_mcMask.visible = false;
         if(SoulSkinControl.getInstance().checkGroupSoulSkin())
         {
            if(m_pageIndex != SoulSkinControl.getInstance().getMallIndex())
            {
               _curPage = 1;
            }
            m_pageIndex = SoulSkinControl.getInstance().getMallIndex();
            switch(SoulSkinControl.getInstance().getMallIndex() - 1)
            {
               case 0:
                  _skinList = SoulSkinModule.getInstance().skinList(SoulSkinControl.getInstance().getGroupIndex());
                  break;
               case 1:
                  _skinList = SoulSkinModule.getInstance().footList();
                  break;
               case 2:
                  _skinList = SoulSkinModule.getInstance().actList(SoulSkinControl.getInstance().getGroupIndex());
                  _loc8_ = SoulSkinModule.getInstance().actMallList(SoulSkinControl.getInstance().getGroupIndex());
                  SoulSkinModule.soulSpecialAct = _loc8_[0];
                  SoulSkinModule.actId = _loc8_[1];
                  break;
               case 3:
                  _skinList = SoulSkinModule.getInstance().waterMallList();
                  break;
               case 4:
                  _skinList = SoulSkinModule.getInstance().haloMallList();
            }
         }
         else
         {
            if(m_pageIndex != SoulSkinControl.getInstance().getPageIndex())
            {
               _curPage = 1;
            }
            _soulData = SoulModel.getInstance().getSoul(SoulSkinControl.getInstance().soulID);
            m_pageIndex = SoulSkinControl.getInstance().getPageIndex();
            switch(SoulSkinControl.getInstance().getPageIndex() - 1)
            {
               case 0:
                  _skinList = SoulSkinModule.getInstance().soulSkinList(_soulData);
                  this.m_mcMask.visible = _soulData.ball.maskId > 0;
                  if(!_isSet)
                  {
                     m_selectIndex = getDefaultCheckIndex();
                     m_checkboxGroup.selectItem(m_selectIndex);
                  }
                  _isSet = false;
                  break;
               case 1:
                  _skinList = SoulSkinModule.getInstance().soulFootList(_soulData);
                  break;
               case 2:
                  _skinList = SoulSkinModule.getInstance().soulSpecialActList(_soulData);
                  break;
               case 3:
                  _skinList = SoulSkinModule.getInstance().getWaterCfgList();
                  _loc1_ = [];
                  _loc7_ = 0;
                  while(_loc7_ < _skinList.length)
                  {
                     _loc5_ = _skinList[_loc7_];
                     _loc6_ = FCopyObj.clone(_loc5_);
                     if(_soulData.ball.waterId == int(_loc5_["Id"]))
                     {
                        _loc5_.num = 1;
                        _loc1_.push(_loc5_);
                     }
                     _loc3_ = int(_loc5_["ItemId"]);
                     _loc2_ = SoulSkinModule.getInstance().checkHasWater(_loc3_);
                     if(_loc2_)
                     {
                        _loc6_.specId = _loc2_[0];
                        _loc6_.num = _loc2_[2];
                        _loc1_.push(_loc6_);
                     }
                     _loc7_++;
                  }
                  _skinList = _loc1_;
                  break;
               case 4:
                  _skinList = SoulSkinModule.getInstance().soulHaloList(_soulData);
                  break;
               case 5:
                  _skinList = null;
                  break;
               case 6:
                  _skinList = null;
            }
         }
         refreshData();
      }
      
      private function refreshData() : void
      {
         var _loc3_:Object = null;
         var _loc1_:int = 0;
         if(_skinList)
         {
            if(_skinList.length % _numPage == 0)
            {
               _maxPage = _skinList.length / _numPage;
            }
            else
            {
               _maxPage = _skinList.length / _numPage + 1;
            }
            m_txtPage.text = _curPage + "/" + _maxPage;
            m_btnPrePage.visible = true;
            m_btnNextPage.visible = true;
            m_txtPage.visible = true;
         }
         if(!_skinList.length || !_maxPage)
         {
            _maxPage = 1;
            m_btnPrePage.visible = false;
            m_btnNextPage.visible = false;
            m_txtPage.visible = false;
         }
         var _loc2_:int = int(m_skinItems.length);
         _loc1_ = 0;
         while(_loc1_ < _loc2_)
         {
            if(_skinList)
            {
               _loc3_ = _skinList[(_curPage - 1) * _numPage + _loc1_];
            }
            else
            {
               _loc3_ = null;
            }
            m_skinItems[_loc1_].resetData(m_pageIndex,_loc3_);
            _loc1_++;
         }
      }
      
      private function onUpdateSkinList(param1:LocalEvent) : void
      {
      }
      
      public function clearSelectItem() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_skinItems.length)
         {
            m_skinItems[_loc1_].clearSelect();
            _loc1_++;
         }
      }
      
      public function addAllEventListener() : void
      {
         var _loc1_:int = 0;
         m_btnPrePage.addEventListener("click",onPrePage);
         m_btnNextPage.addEventListener("click",onNextPage);
         _loc1_ = 0;
         while(_loc1_ < m_skinItems.length)
         {
            m_skinItems[_loc1_].addAllListener();
            _loc1_++;
         }
      }
      
      public function removeAllEventListener() : void
      {
         var _loc1_:int = 0;
         m_btnPrePage.removeEventListener("click",onPrePage);
         m_btnNextPage.removeEventListener("click",onNextPage);
         _loc1_ = 0;
         while(_loc1_ < m_skinItems.length)
         {
            m_skinItems[_loc1_].removeAllListener();
            _loc1_++;
         }
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         _curPage -= 1;
         if(_curPage == 0)
         {
            _curPage = 1;
         }
         refreshData();
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         _curPage += 1;
         if(_curPage > _maxPage)
         {
            _curPage = _maxPage;
         }
         refreshData();
      }
   }
}

