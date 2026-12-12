package func.childrenplay
{
   import control.prompt.PromptWindowControl;
   import func.fashionRoom.FashionDataControl;
   import func.swimming.SwimmingController;
   import net.protocol.activity.laborday.LabordaySend;
   import ui.activity.PromptMsgCanCallBack;
   
   public class ChlidrenplayController
   {
      
      private static var m_instance:ChlidrenplayController;
      
      private var m_panle:ChildrenPlayPanle;
      
      public function ChlidrenplayController()
      {
         super();
      }
      
      public static function get instance() : ChlidrenplayController
      {
         if(m_instance == null)
         {
            m_instance = new ChlidrenplayController();
         }
         return m_instance;
      }
      
      public function onOpenPanle() : void
      {
         if(m_panle == null)
         {
            m_panle = new ChildrenPlayPanle();
         }
         if(!m_panle.isPopUp)
         {
            m_panle.show();
         }
         LabordaySend.requestManWangCityInfo();
      }
      
      public function closePanel() : void
      {
         if(m_panle && m_panle.isPopUp)
         {
            m_panle.hide();
         }
      }
      
      public function onUpdatePanle() : void
      {
         if(m_panle == null)
         {
            return;
         }
         if(m_panle.isPopUp)
         {
            m_panle.updateData();
         }
      }
      
      public function onUpdateRedPoint(param1:Boolean) : void
      {
         if(m_panle == null)
         {
            return;
         }
         if(m_panle && m_panle.isPopUp)
         {
            m_panle.updateRedPoint(param1);
         }
         this.onUpdatePanle();
      }
      
      public function onItemClick() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         if(FashionDataControl.getInstance().checkSwimmingSuit())
         {
            this.onOpenPanle();
         }
         else
         {
            _loc2_ = "没有穿泳装，可不能进入游乐园哦~（参与泳者试炼活动免费拿泳装）";
            _loc1_ = new PromptMsgCanCallBack(_loc2_,"提示",3,onCallback);
            _loc1_.yesLabel = "马上就去";
            PromptWindowControl.getInstance().prompt(_loc1_);
         }
      }
      
      private function onCallback() : void
      {
         SwimmingController.instance.onOpenPanle();
      }
   }
}

