package func.springsignin
{
   import flash.geom.Point;
   import func.rewardBubble.RewardBubbleControl;
   import net.protocol.springsignin.SpringSignInSend;
   
   public class SpringSignInControl
   {
      
      private static var m_instance:SpringSignInControl;
      
      private var m_panelSpringSignIn:SpringSignInPanel;
      
      private var m_curindex:int;
      
      public function SpringSignInControl()
      {
         super();
      }
      
      public static function get instance() : SpringSignInControl
      {
         if(m_instance == null)
         {
            m_instance = new SpringSignInControl();
         }
         return m_instance;
      }
      
      public function onOpenSpringSignInPanel() : void
      {
         if(m_panelSpringSignIn == null)
         {
            m_panelSpringSignIn = new SpringSignInPanel();
         }
         if(!m_panelSpringSignIn.isPopUp)
         {
            m_panelSpringSignIn.show();
         }
      }
      
      public function onUpdateGoldData() : void
      {
         if(m_panelSpringSignIn != null)
         {
            m_panelSpringSignIn.updateItemDate();
         }
      }
      
      public function showReward(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc2_:Object = SpringSignInData.instance.getDayInfoByDay(param1);
         if(_loc2_ == null)
         {
            return;
         }
         _loc4_ = String(_loc2_.RewardList).split(/,/);
         if(_loc4_.length == 2)
         {
            RewardBubbleControl.getInstance().addBubbleByArr([_loc4_],new Point(408,296),1);
         }
      }
      
      public function set onReward(param1:int) : void
      {
         m_curindex = param1;
      }
      
      public function get onReward() : int
      {
         return m_curindex;
      }
      
      public function onUpdateSignInData() : void
      {
         if(m_panelSpringSignIn != null)
         {
            m_panelSpringSignIn.updateSignInData();
         }
      }
      
      public function onTestSignIn() : void
      {
         SpringSignInSend.requestSignInInfo();
      }
      
      public function close() : void
      {
         if(m_panelSpringSignIn != null)
         {
            m_panelSpringSignIn.windowClose();
         }
      }
   }
}

