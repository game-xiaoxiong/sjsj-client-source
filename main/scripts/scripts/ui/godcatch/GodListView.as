package ui.godcatch
{
   import flash.display.MovieClip;
   
   public class GodListView
   {
      
      private var m_mcView:MovieClip;
      
      private var m_vecItems:Vector.<GodListViewItem>;
      
      public function GodListView(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initView();
      }
      
      private function initView() : void
      {
         var _loc1_:int = 0;
         m_vecItems = new Vector.<GodListViewItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_vecItems.push(new GodListViewItem(m_mcView["fla_mcpatch" + _loc1_],_loc1_));
            _loc1_++;
         }
      }
      
      public function updatePatchNum(param1:Array) : void
      {
         if(m_vecItems == null)
         {
            return;
         }
         for each(var _loc2_:GodListViewItem in m_vecItems)
         {
            _loc2_.updatePatchNum(param1);
         }
      }
      
      public function onUpdateIcon() : void
      {
         if(m_vecItems == null)
         {
            return;
         }
         for each(var _loc1_:GodListViewItem in m_vecItems)
         {
            _loc1_.onUpdateIcon();
         }
      }
      
      public function hasItemToAppraisal() : Boolean
      {
         if(m_vecItems == null)
         {
            return false;
         }
         for each(var _loc1_:GodListViewItem in m_vecItems)
         {
            if(_loc1_.isHasAppraisal)
            {
               return true;
            }
         }
         return false;
      }
      
      public function getItemToAppraisal() : Vector.<AppraisalGodData>
      {
         var _loc1_:AppraisalGodData = null;
         var _loc2_:Vector.<AppraisalGodData> = new Vector.<AppraisalGodData>();
         if(m_vecItems == null)
         {
            return _loc2_;
         }
         for each(var _loc3_:GodListViewItem in m_vecItems)
         {
            if(_loc3_.isHasAppraisal)
            {
               _loc1_ = new AppraisalGodData();
               _loc1_.SoulId = GodCatchControl.instance.iSeletedSoulId;
               _loc1_.Quality = _loc3_.iIndex;
               _loc2_.push(_loc1_);
               return _loc2_;
            }
         }
         return _loc2_;
      }
      
      public function refresh(param1:int) : void
      {
         for each(var _loc2_:GodListViewItem in m_vecItems)
         {
            _loc2_.refresh(param1);
         }
      }
   }
}

